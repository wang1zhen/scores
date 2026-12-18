#!/usr/bin/env python3
"""Score workflow CLI. Run with `uv run --locked python -m scripts.workflow`."""
from __future__ import annotations

import argparse
from fractions import Fraction
import json
import os
from pathlib import Path
import re
import shutil
import sys
import xml.etree.ElementTree as ET

from .common import musicxml as mx
from .common.lilypond import (assignment_body, compile_ly, convert, converted_measures,
                              digest, export_xml, managed_text, tool_versions, write_json)
from .projects import BUILD, DEFAULT, ROOT, resolve_project


def harmony_bars(part: ET.Element) -> list[str]:
    """Read chord symbols directly: musicxml2ly can shift them around backups."""
    suffixes = {"major": "", "minor": ":m", "dominant": ":7", "major-seventh": ":maj7",
                "minor-seventh": ":m7", "diminished-seventh": ":dim7",
                "half-diminished": ":m7.5-"}
    def pitch(value, prefix):
        fields = {x[0]: x[1] for x in value[3]}
        letter = fields.get(prefix + "-step", "").lower()
        alter = Fraction(fields.get(prefix + "-alter", "0"))
        if letter not in "cdefgab" or len(letter) != 1 or alter.denominator != 1:
            raise mx.MusicError("Unsupported chord pitch spelling")
        return letter + ("is" * int(alter) if alter > 0 else "es" * -int(alter))
    def length(quarters):
        return "1*" + str(quarters / 4)
    result = []
    for row in mx.measures(part):
        end = Fraction(row["expected"])
        events = sorted(row["harmony"], key=lambda h: Fraction(h[0]))
        position = Fraction()
        pieces = []
        for index, (offset, elements) in enumerate(events):
            offset = Fraction(offset)
            following = Fraction(events[index + 1][0]) if index + 1 < len(events) else end
            if offset < position or following <= offset or following > end:
                raise mx.MusicError(f"Overlapping or out-of-range harmony in measure {row['number']}")
            if offset > position:
                pieces.append("s" + length(offset - position))
            fields = {e[0]: e for e in elements}
            kind = fields["kind"][1]
            degrees = [{child[0]: child[1] for child in e[3]} for e in elements if e[0] == "degree"]
            add9 = kind == "major" and degrees == [
                {"degree-value": "9", "degree-alter": "0", "degree-type": "add"}]
            if kind not in suffixes or (degrees and not add9) or "inversion" in fields:
                raise mx.MusicError(f"Unsupported chord kind/inversion in measure {row['number']}")
            suffix = ":1.3.5.9" if add9 else suffixes[kind]
            symbol = pitch(fields["root"], "root") + length(following - offset) + suffix
            if "bass" in fields:
                symbol += "/" + pitch(fields["bass"], "bass")
            pieces.append(symbol)
            position = following
        if position < end:
            pieces.append("s" + length(end - position))
        result.append(" ".join(pieces) + " |")
    return result


def read_project(path: Path) -> dict:
    if not (path / "project.json").is_file():
        raise mx.MusicError(f"{path.name} has no quartet project.json")
    return json.loads((path / "project.json").read_text())


def read_bars(project: Path, info: dict) -> list[str]:
    body = assignment_body((project / info["file"]).read_text(), info["variable"])
    matches = list(re.finditer(r"(?m)^\s*% @measure (\d+)\s*$", body))
    if not matches or [int(m[1]) for m in matches] != list(range(1, len(matches) + 1)):
        raise mx.MusicError("Keep sequential `% @measure N` markers in each part")
    if body[:matches[0].start()].strip():
        raise mx.MusicError("Place all music inside numbered measure markers")
    return [body[m.end():matches[i + 1].start() if i + 1 < len(matches) else len(body)].strip()
            for i, m in enumerate(matches)]


def context_at(project: Path, info: dict, preceding: list[str]) -> str:
    """v1 accepts constant global context and inline part key/meter/clef changes."""
    global_body = assignment_body((project / "ly/global.ily").read_text(), "global")
    import ly.document
    import ly.music
    from ly.music.items import MusicList
    global_tree = ly.music.document(ly.document.Document("{ " + global_body + " }"))
    if any(x.length() for x in global_tree if isinstance(x, MusicList)):
        raise mx.MusicError("Timed global context is not supported for excerpt exchange; keep key/meter changes inline in the parts")
    initial = read_bars(project, info)[0]
    history = '\\clef "' + info["clef"] + '"\n' + global_body + "\n" + initial + "\n" + "\n".join(preceding)
    patterns = [r'\\clef\s+(?:"[^"]+"|[a-z]+)', r'\\time\s+\d+/\d+',
                r'\\key\s+[a-g][a-z]*\s+\\(?:major|minor)']
    context = []
    for pattern in patterns:
        values = re.findall(pattern, history)
        if not values:
            raise mx.MusicError("Missing excerpt context")
        context.append(values[-1])
    tempos = re.findall(r"\\tempo\s+\d+\.?\s*=\s*\d+", history)
    if tempos:
        context.append(tempos[-1])
    return "\n".join(context)


def incoming_tie(previous: str) -> bool:
    import ly.document
    import ly.music
    from ly.music.items import Durable, Tie
    tree = ly.music.document(ly.document.Document("{ " + previous + " }"))
    pending = False
    def walk(node):
        nonlocal pending
        if isinstance(node, Durable):
            pending = False
        elif isinstance(node, Tie):
            pending = True
        else:
            for child in node:
                walk(child)
    for node in tree:
        walk(node)
    return pending


def open_hairpin(music: str) -> bool:
    import ly.document
    import ly.music
    from ly.music.items import Dynamic
    tree = ly.music.document(ly.document.Document("{ " + music + " }"))
    active = False
    for node in tree.descendants():
        if isinstance(node, Dynamic):
            active = str(node.token) in {"\\<", "\\>"}
    return active


def init_arrangement(args) -> None:
    project, source = args.project.resolve(), args.source.resolve()
    if (project / "project.json").exists() or (project / "ly").exists():
        raise mx.MusicError("Arrangement already exists; reimport into build/ and merge manually")
    root = mx.load(source)
    parts = root.findall("part")
    if len(parts) != 2:
        raise mx.MusicError("The quartet starter expects the existing two-violin source")
    rows = [mx.measures(p) for p in parts]
    if len(rows[0]) != len(rows[1]) or any(mx.validate(r) for r in rows):
        raise mx.MusicError("Source parts have mismatched or invalid measures")
    out = BUILD / project.name / "import"
    text = convert(source, out / "source.ly")
    names = re.findall(r"(?m)^(\w+)\s*=\s*\{", text)
    voice_names = [n for n in names if re.match(r"PartP\w+VoiceOne$", n)]
    if len(voice_names) != 2:
        raise mx.MusicError("Multiple source voices are not supported by the quartet starter")
    count = len(rows[0])
    prepared = {}
    for key, name in zip(["violin1", "violin2"], voice_names):
        prepared[key] = converted_measures(assignment_body(text, name), count)
    first = parts[0].find("measure/attributes")
    if first.findtext("key/fifths") != "1" or first.findtext("time/beats") != "6" or first.findtext("time/beat-type") != "8":
        raise mx.MusicError("This starter is for the current one-sharp, 6/8 source")
    prepared.update({key: ["R1*3/4 |"] * count for key in ["viola", "cello"]})
    if not any(row["harmony"] for row in rows[0]) or any(row["harmony"] for row in rows[1]):
        raise mx.MusicError("Expected chord symbols in the first source part only")
    chord_bars = harmony_bars(parts[0])
    ly_dir = project / "ly"
    ly_dir.mkdir(parents=True)
    config = {"title": project.name.replace("-", " ").title(), "source": os.path.relpath(source, project),
              "source_sha256": digest(source), "measures": count, "parts": {}}
    for index, (key, music) in enumerate(prepared.items()):
        variable = {"violin1": "violinOne", "violin2": "violinTwo", "viola": "violaMusic", "cello": "celloMusic"}[key]
        (ly_dir / (key + ".ily")).write_text(managed_text(variable, music))
        config["parts"][key] = {"file": "ly/" + key + ".ily", "variable": variable,
                                "name": ["Violin I", "Violin II", "Viola (TBD)", "Cello (TBD)"][index],
                                "clef": ["treble", "treble", "alto", "bass"][index],
                                "midi": ["violin", "violin", "viola", "cello"][index],
                                "status": "source transcription" if index < 2 else "uncomposed"}
    (ly_dir / "chords.ily").write_text(managed_text("harmonies", chord_bars, chords=True))
    (ly_dir / "global.ily").write_text('\\version "2.24.4"\n\n% No source tempo was supplied. Set it after listening.\nglobal = { \\key g \\major \\time 6/8 }\n')
    write_json(project / "project.json", config)
    print(f"Created {project}: {count} measures, two source parts and two uncomposed parts")


def export_excerpt(args) -> None:
    project = args.project.resolve()
    config = read_project(project)
    if "edition" in config:
        raise mx.MusicError(f"Run make ai-begin PROJECT={project.name} to import numbered measures first")
    if args.part not in config["parts"]:
        raise mx.MusicError(f"Unknown part; choose {', '.join(config['parts'])}")
    info = config["parts"][args.part]
    bars = read_bars(project, info)
    start, end = parse_range(args.bars)
    if not 1 <= start <= end <= len(bars):
        raise mx.MusicError("Excerpt range is outside the part")
    out = (args.output or BUILD / project.name / "exchange" / f"{args.part}-{start}-{end}").resolve()
    if (out / "manifest.json").exists():
        raise mx.MusicError("Exchange already exists; choose a new --output directory")
    out.mkdir(parents=True, exist_ok=True)
    selected = bars[start - 1:end]
    if start > 1 and incoming_tie(bars[start - 2]):
        raise mx.MusicError("Incoming tie crosses excerpt boundary; include the preceding measure")
    # Expand only simple self-contained phrases; no Scheme or user-defined functions.
    if re.search(r"\\(?:relative|include|after|transpose|repeat|articulate|cadenzaOn)\b|#|<<", "\n".join(selected)):
        raise mx.MusicError("Complex phrase cannot be exchanged safely; use LilyPond or select a simpler range")
    context = context_at(project, info, bars[:start - 1])
    text = '\\version "2.24.4"\n\\score { \\new Staff {\n' + context + "\n" + "\n".join(selected) + "\n} \\layout {} }\n"
    wrapper = out / "excerpt.ly"
    wrapper.write_text(text)
    root = export_xml(text, out / "baseline.musicxml")
    rows = mx.measures(root.find("part"))
    if len(rows) != end - start + 1:
        raise mx.MusicError("Exporter changed the measure count")
    errors = mx.boundary_errors(rows)
    if open_hairpin("\n".join(bars[:start - 1])) or open_hairpin("\n".join(selected)):
        errors.append("Hairpin crosses excerpt boundary; select its complete phrase")
    if errors:
        raise mx.MusicError("; ".join(errors))
    # Independent python-ly music-tree duration check for each source measure.
    import ly.document
    import ly.music
    from ly.music.items import MusicList
    for index, (music, row) in enumerate(zip(selected, rows), start):
        tree = ly.music.document(ly.document.Document("{ " + music + " }"))
        expressions = [x for x in tree if isinstance(x, MusicList)]
        if len(expressions) != 1 or expressions[0].length() * 4 != Fraction(row["extent"]):
            raise mx.MusicError(f"Exporter changed musical duration in measure {index}")
    compile_ly(wrapper, out / "excerpt")
    shutil.copyfile(out / "baseline.musicxml", out / "edit.musicxml")
    paths = [info["file"], "ly/global.ily", "project.json"]
    manifest = {"version": 1, "project": str(project), "part": args.part, "bars": [start, end],
                "context": context, "tools": tool_versions(),
                "baseline_sha256": digest(out / "baseline.musicxml"),
                "source_files": {p: digest(project / p) for p in paths}}
    write_json(out / "manifest.json", manifest)
    print(f"Open {out / 'edit.musicxml'} in MuseScore; keep baseline.musicxml and manifest.json unchanged")


def checked_return(manifest_path: Path, edited: Path) -> tuple[dict, list[str]]:
    manifest = json.loads(manifest_path.read_text())
    if manifest.get("version") != 1:
        raise mx.MusicError("Unsupported exchange manifest version")
    project = Path(manifest["project"])
    # A pre-migration exchange still has to pass every original hash check.
    if project.parent == ROOT and not project.exists():
        project = resolve_project(project.name)
    for name, expected in manifest["source_files"].items():
        if digest(project / name) != expected:
            raise mx.MusicError(f"Stale exchange: {name} changed; export the phrase again")
    baseline = manifest_path.parent / "baseline.musicxml"
    if digest(baseline) != manifest["baseline_sha256"]:
        raise mx.MusicError("Exchange baseline was modified")
    left, right = mx.load(baseline), mx.load(edited)
    if len(right.findall("part")) != 1:
        raise mx.MusicError("Return exactly one part")
    a, b = mx.measures(left.find("part")), mx.measures(right.find("part"))
    if len(a) != len(b):
        raise mx.MusicError(f"Measure count changed: {len(a)} -> {len(b)}")
    errors = mx.validate(b) + mx.boundary_errors(b)
    if len({tuple(note["voice"]) for row in b for note in row["notes"]}) > 1:
        errors.append("Return a single instrumental voice; polyphony is not supported for excerpt exchange")
    if any(row["harmony"] for row in b):
        errors.append("Edit chord symbols in ly/chords.ily; excerpt exchange is for one instrumental part")
    if errors:
        raise mx.MusicError("; ".join(errors))
    return manifest, mx.compare(a, b)


def check_excerpt(args) -> None:
    if args.manifest:
        _, differences = checked_return(args.manifest.resolve(), args.edited.resolve())
    else:
        left, right = mx.load(args.baseline), mx.load(args.edited)
        ids_a, ids_b = [x.get("id") for x in left.findall("part")], [x.get("id") for x in right.findall("part")]
        if len(ids_a) != len(ids_b):
            raise mx.MusicError("Part count changed")
        differences = []
        for a, b in zip(left.findall("part"), right.findall("part")):
            rows = mx.measures(b)
            errors = mx.validate(rows)
            if errors:
                raise mx.MusicError("; ".join(errors))
            differences += [f"{a.get('id')}: {d}" for d in mx.compare(mx.measures(a), rows)]
    print("\n".join(differences) if differences else "Music content unchanged")
    if differences and not args.allow_changes:
        raise mx.MusicError("Musical differences detected; use --allow-changes to review intentional edits")


def prepare_return(args) -> None:
    manifest_path = args.manifest.resolve()
    manifest, differences = checked_return(manifest_path, args.edited.resolve())
    out = manifest_path.parent / "return"
    if out.exists():
        raise mx.MusicError("Return candidate already exists; use a fresh exchange for another edit")
    out.mkdir()
    shutil.copyfile(args.edited, out / "edited.musicxml")
    text = convert(out / "edited.musicxml", out / "converted.ly")
    log = (out / "converted.import.log").read_text()
    if "warning:" in log.lower():
        raise mx.MusicError(f"Return conversion has warnings; inspect {out / 'converted.import.log'}")
    voices = re.findall(r"(?m)^(\w+)\s*=\s*\{", text)
    voices = [n for n in voices if re.match(r"PartP\w+VoiceOne$", n)]
    if len(voices) != 1:
        raise mx.MusicError("Return conversion contains unsupported multiple voices")
    bars = converted_measures(assignment_body(text, voices[0]), manifest["bars"][1] - manifest["bars"][0] + 1)
    compile_ly(out / "converted.ly", out / "preview")
    # Re-export a minimal wrapper and compare before making a merge candidate.
    wrapper = '\\version "2.24.4"\n\\score { \\new Staff {\n' + "\n".join(bars) + "\n} }\n"
    roundtrip = export_xml(wrapper, out / "verified.musicxml")
    differences2 = mx.compare(mx.measures(mx.load(args.edited).find("part")), mx.measures(roundtrip.find("part")))
    if differences2:
        raise mx.MusicError("Return conversion lost music: " + "; ".join(differences2))
    start = manifest["bars"][0]
    candidate = "\n".join(f"  % @measure {i}\n  {bar}" for i, bar in enumerate(bars, start)) + "\n"
    (out / "candidate.ily").write_text(candidate)
    (out / "changes.txt").write_text("\n".join(differences or ["Music content unchanged"]) + "\n")
    write_json(out / "merge.json", {"manifest": str(manifest_path), "part": manifest["part"],
                                    "bars": manifest["bars"], "source_files": manifest["source_files"],
                                    "instructions": "Replace only the numbered measures after reviewing candidate.ily; recheck source hashes immediately before merging."})
    print(f"Review {out / 'candidate.ily'} and {out / 'changes.txt'}; master files were not overwritten")


def section_labels(chords: list[str]) -> dict[int, str]:
    return {n: m[1].strip() for n, bar in enumerate(chords, 1)
            if (m := re.search(r"(?m)^\s*% @section (.+)$", bar))}


def build_edition(project: Path, config: dict, target: str, out: Path) -> None:
    """Compile a hand-engraved score with a parallel, timed global voice."""
    score = project / config["edition"]
    write_json(out / "tools.json", tool_versions())
    if target != "parts":
        compile_ly(score, out / "quartet")
    else:
        for key, info in config["parts"].items():
            source = out / (key + ".ly")
            directory = score.parent / "edition"
            source.write_text(
                '\\version "2.24.4"\n'
                f'\\include "{directory}/global.ily"\n'
                f'\\include "{directory}/{key}.ily"\n'
                f'\\header {{ title = "{config["title"]}" subtitle = "{info["name"]}" tagline = ##f }}\n'
                f'\\score {{ \\new Staff {{ \\clef {info["clef"]} '
                f'<< \\global \\{info["variable"]} >> }} \\layout {{}} }}\n')
            compile_ly(source, out / key)
    print(out)


def build_arrangement(args) -> None:
    project = args.project.resolve()
    config = read_project(project)
    out = BUILD / project.name / args.target
    out.mkdir(parents=True, exist_ok=True)
    if "edition" in config:
        build_edition(project, config, args.target, out)
        return
    includes = '\\version "2.24.4"\n' + "\n".join('\\include "' + str((project / p).resolve()) + '"' for p in
                                                       ["ly/global.ily", "ly/chords.ily"] + [i["file"] for i in config["parts"].values()])
    (out / "tools.json").write_text(json.dumps(tool_versions(), indent=2) + "\n")
    for key, info in config["parts"].items():
        if len(read_bars(project, info)) != config["measures"]:
            raise mx.MusicError(f"{key} measure count differs from project.json")
    chords = read_bars(project, {"file": "ly/chords.ily", "variable": "harmonies"})
    sections = section_labels(chords)
    first_info = config["parts"]["violin1"]
    lead = read_bars(project, first_info)
    tempo = re.search(r'\\tempo\s+\d+\.?\s*=\s*\d+', lead[0])
    # An independent skip voice keeps rehearsal marks out of the played parts.
    marks = []
    page_turn = min(sections, key=lambda n: abs(n - len(chords) / 2), default=None)
    for n, bar in enumerate(chords, 1):
        if not sections:
            break
        if n == page_turn and args.target == "parts":
            marks.append(r'\pageBreak')
        if args.target == "parts" and r'\tempo "rit."' in lead[n-1]:
            marks.append(r'\tempo "rit."')
        if n in sections:
            label = json.dumps(sections[n], ensure_ascii=False)
            marks.append(r'\mark \markup \box \pad-around #0.4 \bold ' + label)
        # A silent copy of each chord duration follows meter changes too.
        tokens = re.sub(r"%[^\n]*", "", bar).replace("|", " ").split()
        for token in tokens:
            length = re.match(r"[a-gs](?:is|es)*(\d+\.*(?:\*\d+(?:/\d+)?)?)", token)
            if not length:
                raise mx.MusicError(f"Missing chord duration at measure {n}")
            marks.append("s" + length[1])

    first_bar = lead[0]

    def staff(info, show_marks=False):
        name = info["name"].removesuffix(" (TBD)") if sections else info["name"]
        notes = r'{ \clef "' + info["clef"] + '" \\global \\' + info["variable"] + ' }'
        if tempo and args.target == "parts" and info != first_info:
            notes = "{ " + tempo[0] + " " + notes + " }"
        if sections and show_marks and args.target != "midi":
            cues = [m for m in marks if info != first_info or m != r'\tempo "rit."']
            notes = '<< ' + notes + ' { ' + ' '.join(cues) + ' } >>'
        # LilyPond prints a ritardando and fermata without changing MIDI timing.
        # In a 6/8 coda, decelerate over four dotted beats and hold the last chord.
        if (args.target == "midi" and info == first_info and len(lead) >= 3
                and r'\tempo "rit."' in lead[-3] and r'\fermata' in lead[-1]
                and r'\time 6/8' in first_bar and tempo and tempo[0].startswith(r'\tempo 4 =')):
            bpm = int(tempo[0].split('=')[1])
            timing = ([f's2.*{len(lead)-3}'] if len(lead) > 3 else []) + ['s4.']
            for fraction, duration in ((.93, 's4.'), (.86, 's4.'), (.79, 's4.'), (.48, 's2.')):
                timing.append(r'\tempo 4 = ' + str(round(bpm * fraction)))
                timing.append(duration)
            notes = '<< ' + notes + ' { ' + ' '.join(timing) + ' } >>'
        return r'\new Staff \with { instrumentName = "' + name + '" midiInstrument = "' + info["midi"] + '" } ' + notes
    sets = list(config["parts"].items()) if args.target == "parts" else [("quartet", None)]
    for name, info in sets:
        music = staff(info, True) if info else '\\new StaffGroup <<\n' + "\n".join(staff(i, k == "violin1") for k, i in config["parts"].items()) + "\n>>"
        if args.target == "score":
            chord_context = context_at(project, first_info, [first_bar])
            if tempo:
                chord_context = chord_context.replace(tempo[0], "")
            music = "<< \\new ChordNames { " + chord_context + " \\harmonies }\n" + music + " >>"
        score = "\\score {\n" + music + ("\n\\midi {}" if args.target == "midi" else "\n\\layout {}") + "\n}\n"
        label = info["name"].removesuffix(" (TBD)") if info else "String Quartet"
        title = config.get("display_title", config["title"])
        subtitle = config["title"] + "   ·   " + label if title != config["title"] else label
        if any(p.get("status") == "uncomposed" for p in config["parts"].values()):
            subtitle += " (working draft)"
        header = f'\\header {{ title = "{title}" subtitle = "{subtitle}" tagline = ##f }}\n'
        if sections:
            header += '#(set-global-staff-size ' + ('18' if info else '16') + ')\n'
            header += '\\paper { indent = 20\\mm short-indent = 4\\mm }\n'
            if args.target == "midi" and not tempo and config.get("fallback_tempo"):
                score = score.replace(r'\midi {}', r'\midi { \tempo ' + config['fallback_tempo'] + ' }')
        driver = out / (name + ".ly")
        driver.write_text(includes + "\n" + header + score)
        compile_ly(driver, out / name)
    print(out)


def parse_range(value: str) -> tuple[int, int]:
    match = re.fullmatch(r"(\d+)-(\d+)", value)
    if not match:
        raise mx.MusicError("Use inclusive bar range START-END, e.g. 9-16")
    return int(match[1]), int(match[2])


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("ai-begin")
    p.add_argument("--project", type=resolve_project, default=DEFAULT)
    p.add_argument("--source", type=Path)
    def begin_cycle(a):
        from .cycle import begin
        begin(a.project, a.source)
    p.set_defaults(func=begin_cycle)
    p = commands.add_parser("ai-finish")
    p.add_argument("--project", type=resolve_project, default=DEFAULT)
    def finish_cycle(a):
        from .cycle import finish
        finish(a.project)
    p.set_defaults(func=finish_cycle)
    p = commands.add_parser("musescore-check")
    p.add_argument("source", type=Path)
    def check_musescore(a):
        from .common.musescore import verify
        print(verify(a.source, BUILD / "musescore-diagnostics/check"))
    p.set_defaults(func=check_musescore)
    p = commands.add_parser("import-musicxml")
    p.add_argument("source", type=Path)
    p.add_argument("--output", type=Path, required=True)
    p.set_defaults(func=lambda a: print(a.output) if convert(a.source, a.output) else None)
    p = commands.add_parser("init-arrangement")
    p.add_argument("--source", type=Path, required=True)
    p.add_argument("--project", type=Path, default=DEFAULT)
    p.set_defaults(func=init_arrangement)
    p = commands.add_parser("export-excerpt")
    p.add_argument("--project", type=resolve_project, default=DEFAULT)
    p.add_argument("--part", required=True)
    p.add_argument("--bars", required=True)
    p.add_argument("--output", type=Path)
    p.set_defaults(func=export_excerpt)
    p = commands.add_parser("check-excerpt")
    baseline = p.add_mutually_exclusive_group(required=True)
    baseline.add_argument("--manifest", type=Path)
    baseline.add_argument("--baseline", type=Path)
    p.add_argument("--edited", type=Path, required=True)
    p.add_argument("--allow-changes", action="store_true")
    p.set_defaults(func=check_excerpt)
    p = commands.add_parser("prepare-return")
    p.add_argument("--manifest", type=Path, required=True)
    p.add_argument("--edited", type=Path, required=True)
    p.set_defaults(func=prepare_return)
    p = commands.add_parser("build")
    p.add_argument("--project", type=resolve_project, default=DEFAULT)
    p.add_argument("--target", choices=["score", "parts", "midi"], default="score")
    p.set_defaults(func=build_arrangement)
    p = commands.add_parser("doctor")
    p.set_defaults(func=lambda _: print(json.dumps(tool_versions(), indent=2)))
    args = parser.parse_args()
    try:
        args.func(args)
    except (ValueError, OSError, ET.ParseError, KeyError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
