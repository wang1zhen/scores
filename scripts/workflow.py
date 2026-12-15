#!/usr/bin/env python3
"""Score workflow CLI. Run with `uv run --locked python -m scripts.workflow`."""
from __future__ import annotations

import argparse
import contextlib
from fractions import Fraction
import hashlib
import io
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET

from . import musicxml as mx

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build"


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_json(path: Path, data) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


def run(command: list[str], log: Path, *, cwd: Path | None = None) -> str:
    log.parent.mkdir(parents=True, exist_ok=True)
    try:
        result = subprocess.run(command, cwd=cwd, capture_output=True, text=True)
    except FileNotFoundError as error:
        raise mx.MusicError(f"Missing tool {command[0]}") from error
    output = result.stdout + result.stderr
    log.write_text(output)
    if result.returncode:
        raise mx.MusicError(f"{command[0]} failed ({result.returncode}); see {log}\n{output[-2000:]}")
    return output


def tool_versions() -> dict:
    from importlib.metadata import version
    return {"python": sys.version.split()[0], "python-ly": version("python-ly"),
            "lilypond": subprocess.check_output(["lilypond", "--version"], text=True).splitlines()[0]}


def convert(source: Path, destination: Path) -> str:
    if destination.suffix != ".ly" or source.resolve() == destination.resolve():
        raise mx.MusicError("Conversion output must be a separate .ly file")
    if destination.exists():
        raise mx.MusicError(f"Conversion output already exists: {destination}; choose a new path")
    destination.parent.mkdir(parents=True, exist_ok=True)
    log = destination.with_suffix(".import.log")
    command = ["musicxml2ly", "--absolute", "--no-page-layout", "--no-stem-directions",
               "--no-rest-positions"]
    # 2.26 adds font-size tweaks that python-ly cannot export. 2.24 lacks this flag.
    if "--dynamics-scale" in run(["musicxml2ly", "--help"], log):
        command.append("--dynamics-scale=0")
    output = run([*command, "--output=" + str(destination), str(source.resolve())], log)
    write_json(destination.with_suffix(".import.json"), {
        "source": str(source.resolve()), "sha256": digest(source), "tools": tool_versions(),
        "warnings": [line for line in output.splitlines() if "warning:" in line.lower()]})
    return destination.read_text()


def assignment_body(text: str, name: str) -> str:
    """Use LilyPond lexical tokens, so braces in strings/comments do not delimit music."""
    import ly.document
    from ly.lex.lilypond import OpenBracket, CloseBracket
    match = re.search(r"(?m)^" + re.escape(name) + r"\s*=", text)
    if not match:
        raise mx.MusicError(f"Cannot find music variable {name}")
    doc = ly.document.Document(text)
    source = ly.document.Source(ly.document.Cursor(doc), True, tokens_with_position=True)
    depth, begin = 0, None
    for token in source:
        if token.pos < match.end():
            continue
        if isinstance(token, OpenBracket):
            if begin is None:
                begin = token.end
            depth += 1
        elif isinstance(token, CloseBracket) and begin is not None:
            depth -= 1
            if depth == 0:
                return text[begin:token.pos].strip()
    raise mx.MusicError(f"Unclosed music variable {name}")


def converted_measures(body: str, count: int) -> list[str]:
    # 2.24 can use a check as the bar label. 2.26 can add one after a labelled bar.
    body = re.sub(r"\|\s*\\barNumberCheck\s+#(\d+)", r"| % \1\n", body)
    body = re.sub(r"\\barNumberCheck\s+#\d+", "", body)
    # 2.24 merges consecutive full-bar rests; restore individual bar boundaries.
    def expand_rests(match):
        rest, repeats, following = match.groups()
        return "\n".join(f"{rest} | % {number}" for number in
                         range(int(following) - int(repeats) + 1, int(following) + 1))
    body = re.sub(r"\b(R\d+\.*)\*(\d+)\s*\|\s*%\s*(\d+)", expand_rests, body)
    result, begin = [], 0
    for match in re.finditer(r"\|\s*%\s*(\d+)\s*\n", body):
        if int(match[1]) != len(result) + 1:
            raise mx.MusicError("Converter measure labels are not sequential; inspect the import log")
        result.append(body[begin:match.start()].strip() + " |")
        begin = match.end()
    tail = body[begin:].strip()
    if tail:
        rest = re.fullmatch(r'(R\d+\.*)\*(\d+)(\s*\\bar\s+"[^"]+")?', tail)
        if rest:
            result.extend([rest[1] + " |"] * int(rest[2]))
            if rest[3]:
                result[-1] = rest[1] + rest[3]
        else:
            result.append(tail)
    if len(result) == count + 1:
        import ly.document
        import ly.music
        from ly.music.items import MusicList
        # 2.24 may label the first bar before its notes, after initial context.
        prefix = result[0].removesuffix(" |").strip()
        tree = ly.music.document(ly.document.Document("{ " + prefix + " }"))
        expressions = [node for node in tree if isinstance(node, MusicList)]
        if len(expressions) == 1 and expressions[0].length() == 0:
            result[1] = prefix + "\n" + result[1]
            result = result[1:]
    if len(result) != count:
        raise mx.MusicError(f"Converted measure count {len(result)} != source count {count}")
    return result


def managed_text(variable: str, bars: list[str], *, chords: bool = False) -> str:
    body = "\n".join(f"  % @measure {index}\n  {music}" for index, music in enumerate(bars, 1))
    return '\\version "2.24.4"\n\n' + variable + " = " + ("\\chordmode " if chords else "") + "{\n" + body + "\n}\n"


def harmony_bars(part: ET.Element) -> list[str]:
    """Read chord symbols directly: musicxml2ly can shift them around backups."""
    suffixes = {"major": "", "minor": ":m", "dominant": ":7", "major-seventh": ":maj7",
                "minor-seventh": ":m7", "diminished-seventh": ":dim7"}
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
            if kind not in suffixes or "degree" in fields or "inversion" in fields:
                raise mx.MusicError(f"Unsupported chord kind/inversion in measure {row['number']}")
            symbol = pitch(fields["root"], "root") + length(following - offset) + suffixes[kind]
            if "bass" in fields:
                symbol += "/" + pitch(fields["bass"], "bass")
            pieces.append(symbol)
            position = following
        if position < end:
            pieces.append("s" + length(end - position))
        result.append(" ".join(pieces) + " |")
    return result


def read_project(path: Path) -> dict:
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


def export_xml(text: str, destination: Path) -> ET.Element:
    import ly.document
    import ly.music
    from ly.music.items import Chord, Note
    import ly.musicxml
    tree = ly.music.document(ly.document.Document(text))
    if any(isinstance(n, Chord) and sum(isinstance(c, Note) for c in n) > 1 for n in tree.descendants()):
        raise mx.MusicError("python-ly 0.9.10 can misplace double stops across measures; edit this phrase directly in LilyPond")
    if re.search(r"\\(?:tuplet|times)\b", text):
        raise mx.MusicError("python-ly 0.9.10 can misplace tuplets across measures; edit this phrase directly in LilyPond")
    messages = io.StringIO()
    try:
        with contextlib.redirect_stdout(messages), contextlib.redirect_stderr(messages):
            writer = ly.musicxml.writer()
            writer.parse_text(text)
            xml = writer.musicxml()
    except Exception as error:
        raise mx.MusicError(f"python-ly cannot export this phrase: {error}") from error
    destination.with_suffix(".export.log").write_text(messages.getvalue())
    if messages.getvalue().strip():
        raise mx.MusicError(f"Unsupported export constructs; see {destination.with_suffix('.export.log')}")
    xml.write(str(destination))
    root = mx.load(destination)
    if len(root.findall("part")) != 1:
        raise mx.MusicError("Excerpt must contain exactly one part")
    errors = mx.validate(mx.measures(root.find("part")))
    if errors:
        raise mx.MusicError("; ".join(errors))
    return root


def compile_ly(source: Path, out: Path) -> None:
    out.parent.mkdir(parents=True, exist_ok=True)
    output = run(["lilypond", "-I", str(source.parent), "--output=" + str(out), str(source.resolve())], out.with_suffix(".build.log"))
    bad = [x for x in output.splitlines() if "barcheck failed" in x.lower() or "unterminated" in x.lower()]
    if bad:
        raise mx.MusicError("; ".join(bad))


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
    config = {"title": "Haruhikage", "source": os.path.relpath(source, project),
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


def build_arrangement(args) -> None:
    project = args.project.resolve()
    config = read_project(project)
    out = BUILD / project.name / args.target
    out.mkdir(parents=True, exist_ok=True)
    includes = '\\version "2.24.4"\n' + "\n".join('\\include "' + str((project / p).resolve()) + '"' for p in
                                                       ["ly/global.ily", "ly/chords.ily"] + [i["file"] for i in config["parts"].values()])
    (out / "tools.json").write_text(json.dumps(tool_versions(), indent=2) + "\n")
    for key, info in config["parts"].items():
        if len(read_bars(project, info)) != config["measures"]:
            raise mx.MusicError(f"{key} measure count differs from project.json")
    def staff(info):
        return '\\new Staff \\with { instrumentName = "' + info["name"] + '" midiInstrument = "' + info["midi"] + '" } { \\clef "' + info["clef"] + '" \\global \\' + info["variable"] + ' }'
    sets = list(config["parts"].items()) if args.target == "parts" else [("quartet", None)]
    for name, info in sets:
        music = staff(info) if info else '\\new StaffGroup <<\n' + "\n".join(staff(i) for i in config["parts"].values()) + "\n>>"
        if args.target == "score":
            first_info = config["parts"]["violin1"]
            chord_context = context_at(project, first_info, read_bars(project, first_info)[:1])
            music = "<< \\new ChordNames { " + chord_context + " \\harmonies }\n" + music + " >>"
        score = "\\score {\n" + music + ("\n\\midi {}" if args.target == "midi" else "\n\\layout {}") + "\n}\n"
        header = '\\header { title = "' + config["title"] + '" subtitle = "Arrangement working draft; Viola and Cello TBD" tagline = ##f }\n'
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
    p.add_argument("--project", type=Path, default=ROOT / "haruhikage")
    p.add_argument("--source", type=Path)
    def begin_cycle(a):
        from .cycle import begin
        begin(a.project, a.source)
    p.set_defaults(func=begin_cycle)
    p = commands.add_parser("ai-finish")
    p.add_argument("--project", type=Path, default=ROOT / "haruhikage")
    def finish_cycle(a):
        from .cycle import finish
        finish(a.project)
    p.set_defaults(func=finish_cycle)
    p = commands.add_parser("musescore-check")
    p.add_argument("source", type=Path)
    def check_musescore(a):
        from .musescore import verify
        print(verify(a.source, BUILD / "musescore-diagnostics/check"))
    p.set_defaults(func=check_musescore)
    p = commands.add_parser("import-musicxml")
    p.add_argument("source", type=Path)
    p.add_argument("--output", type=Path, required=True)
    p.set_defaults(func=lambda a: print(a.output) if convert(a.source, a.output) else None)
    p = commands.add_parser("init-arrangement")
    p.add_argument("--source", type=Path, required=True)
    p.add_argument("--project", type=Path, default=ROOT / "haruhikage")
    p.set_defaults(func=init_arrangement)
    p = commands.add_parser("export-excerpt")
    p.add_argument("--project", type=Path, default=ROOT / "haruhikage")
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
    p.add_argument("--project", type=Path, default=ROOT / "haruhikage")
    p.add_argument("--target", choices=["score", "parts", "midi"], default="score")
    p.set_defaults(func=build_arrangement)
    p = commands.add_parser("doctor")
    p.set_defaults(func=lambda _: print(json.dumps(tool_versions(), indent=2)))
    args = parser.parse_args()
    try:
        args.func(args)
    except (mx.MusicError, OSError, ET.ParseError, KeyError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
