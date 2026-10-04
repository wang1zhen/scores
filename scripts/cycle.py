"""MusicXML-led, loss-checked Haruhikage editing sessions."""
from __future__ import annotations

import copy
from datetime import datetime, timezone
from fractions import Fraction
import json
from pathlib import Path
import re
import shutil
from types import SimpleNamespace
import uuid
import xml.etree.ElementTree as ET

from . import musicxml as mx
from . import workflow as wf
from . import musescore

PARTS = ["violin1", "violin2", "viola", "cello"]
STATE = "workflow.json"


def state(project):
    path = project / STATE
    return json.loads(path.read_text()) if path.exists() else {}


def music_text(bar: str) -> str:
    return re.sub(r"\s+", " ", re.sub(r"%[^\n]*", "", bar)).strip()


def direction_commands(bar: str) -> list[str]:
    # Keep original MusicXML offsets for directions when only pitches/rhythm
    # changed. musicxml2ly's placement of some imported dynamics is approximate.
    return re.findall(r'\\(?:after\s+\d+(?:\*\d+)?|[<>!]|(?:p{1,5}|f{1,5}|mf|mp|sfz|sfp|fp)\b|tempo\b[^\n|]*)', bar)


def choose_source(project: Path, explicit: Path | None, previous: dict) -> Path:
    if explicit:
        return explicit.resolve()
    incoming = project / "inbox/current.musicxml"
    if incoming.exists() and (not previous or wf.digest(incoming) != previous.get("inbox_sha256")):
        return incoming
    manual = Path(previous.get("manual_source", str(incoming)))
    if manual.exists() and wf.digest(manual) != previous.get("manual_sha256"):
        return manual
    review = Path(previous.get("review", str(incoming)))
    if previous.get("status") == "complete" and review.exists():
        if wf.digest(review) != previous.get("review_sha256"):
            raise mx.MusicError("Published review was changed; pass its path explicitly with SOURCE=...")
        return review
    if incoming.exists():
        return incoming
    raise mx.MusicError("Export MuseScore to haruhikage/inbox/current.musicxml or pass SOURCE=...")


def begin(project: Path, source: Path | None = None) -> Path:
    project = project.resolve()
    previous = state(project)
    if previous.get("status") == "editing":
        active = Path(previous["cycle"])
        if source and source.resolve() != Path(previous["input_source"]):
            raise mx.MusicError("An editing session is already active; finish it before importing another source")
        if wf.digest(Path(previous["input_source"])) != previous["input_sha256"]:
            raise mx.MusicError("MusicXML changed during the active session; preserve/finish that session before reimporting")
        print(f"Continue active session: {active}")
        return active
    source = choose_source(project, source, previous).resolve()
    root = mx.load(source)
    source_parts = root.findall("part")
    if len(source_parts) not in (2, 4):
        raise mx.MusicError("Export Violin I/II, or all four quartet parts, in that order")
    rows = [mx.measures(p) for p in source_parts]
    if not rows[0] or any(len(r) != len(rows[0]) or mx.validate(r) for r in rows):
        raise mx.MusicError("Source parts must have equal, valid measure counts")
    if any(r["implicit"] for part in rows for r in part):
        raise mx.MusicError("Pickup measures are not yet supported by the whole-score workflow")
    identifier = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ-") + uuid.uuid4().hex[:8]
    directory = wf.BUILD / project.name / "cycles" / identifier
    directory.mkdir(parents=True)
    shutil.copyfile(source, directory / "input.musicxml")
    # Keep the input MusicXML readable in MuseScore before touching the master.
    musescore.verify(directory / "input.musicxml", directory / "input-check")
    wf.write_json(directory / "tools.json", {**wf.tool_versions(),
                  "musescore": musescore.execute(["--version"], directory / "version-check").strip()})
    converted = wf.convert(directory / "input.musicxml", directory / "import.ly")
    names = re.findall(r"(?m)^(Part\w+VoiceOne)\s*=\s*\{", converted)
    all_voices = re.findall(r"(?m)^(Part\w+Voice(?:One|Two|Three|Four))\s*=", converted)
    if len(names) != len(source_parts) or len(all_voices) != len(names):
        raise mx.MusicError("One musical voice per instrument is required; multiple voices are not safely convertible")
    config = wf.read_project(project)
    config["measures"] = len(rows[0])
    staged = directory / "imported"
    (staged / "ly").mkdir(parents=True)
    baseline = copy.deepcopy(root)
    listing = baseline.find("part-list")
    existing = baseline.findall("part")
    metadata = {}
    for index, key in enumerate(PARTS):
        info = config["parts"][key]
        if index < len(source_parts):
            bars = wf.converted_measures(wf.assignment_body(converted, names[index]), config["measures"])
            part_id = existing[index].get("id")
            info["status"] = "uncomposed" if info.get("status") == "uncomposed" and all(
                note["pitch"] == ("rest",) for row in rows[index] for note in row["notes"]) else "MuseScore input"
            descriptor = listing.findall("score-part")[index]
            info["name"] = descriptor.findtext("part-name", info["name"])
        else:
            # Missing parts stay visibly uncomposed, rather than reusing stale AI music.
            first_bars = metadata["violin1"]["bars"]
            bars = []
            for original_bar, row in zip(first_bars, rows[0]):
                commands = re.findall(r'\\time\s+\d+/\d+|\\key\s+[a-g][a-z]*\s+\\(?:major|minor)', original_bar)
                bars.append(" ".join(commands) + f" R1*{Fraction(row['expected']) / 4} |")
            part_id = f"AI{index + 1}"
            descriptor = ET.SubElement(listing, "score-part", id=part_id)
            ET.SubElement(descriptor, "part-name").text = info["name"]
            target = ET.SubElement(baseline, "part", id=part_id)
            divisions = 1024
            for n, row in enumerate(rows[0], 1):
                measure = ET.SubElement(target, "measure", number=str(n))
                attrs = copy.deepcopy(source_parts[0].findall("measure")[n-1].find("attributes"))
                if attrs is None:
                    attrs = ET.Element("attributes")
                for child in list(attrs):
                    if child.tag in {"clef", "divisions", "staves", "transpose"}:
                        attrs.remove(child)
                ET.SubElement(attrs, "divisions").text = str(divisions)
                clef = ET.SubElement(attrs, "clef")
                ET.SubElement(clef, "sign").text = "C" if key == "viola" else "F"
                ET.SubElement(clef, "line").text = "3" if key == "viola" else "4"
                measure.append(attrs)
                note = ET.SubElement(measure, "note")
                ET.SubElement(note, "rest", measure="yes")
                ET.SubElement(note, "duration").text = str(int(Fraction(row["expected"]) * divisions))
            info["status"] = "uncomposed"
        (staged / info["file"]).write_text(wf.managed_text(info["variable"], bars))
        metadata[key] = {"id": part_id, "bars": bars}
    # Each imported part carries its own exact initial and later context.
    (staged / "ly/global.ily").write_text('\\version "2.26.0"\nglobal = {}\n')
    chord_part = source_parts[0]
    if any(r["harmony"] for part in rows[1:] for r in part):
        raise mx.MusicError("Keep the shared chord symbols in Violin I only")
    chords = wf.harmony_bars(chord_part)
    (staged / "ly/chords.ily").write_text(wf.managed_text("harmonies", chords, chords=True))
    ET.indent(baseline)
    ET.ElementTree(baseline).write(directory / "baseline.musicxml", encoding="utf-8", xml_declaration=True)
    wf.write_json(directory / "baseline.json", {"parts": metadata, "chords": chords,
                  "sha256": wf.digest(directory / "baseline.musicxml")})
    shutil.copytree(project / "ly", directory / "before/ly")
    shutil.copyfile(project / "project.json", directory / "before/project.json")
    for path in (staged / "ly").glob("*.ily"):
        shutil.copyfile(path, project / "ly" / path.name)
    wf.write_json(project / "project.json", config)
    incoming = project / "inbox/current.musicxml"
    manual_source = source if source != Path(previous.get("review", "")) else Path(previous["manual_source"])
    wf.write_json(project / STATE, {"status": "editing", "cycle": str(directory),
                  "input_source": str(source), "input_sha256": wf.digest(source),
                  "manual_source": str(manual_source), "manual_sha256": wf.digest(manual_source),
                  "inbox_sha256": wf.digest(incoming) if incoming.exists() else None,
                  "config_sha256": wf.digest(project / "project.json"),
                  "global_sha256": wf.digest(project / "ly/global.ily")})
    print(f"Imported {source}; edit {project / 'ly'} then run make ai-finish")
    return directory


def xml_harmonies(bar: str, expected: Fraction, divisions: Fraction) -> list[ET.Element]:
    """Strict subset of chordmode, preserving slash bass and exact onset."""
    bar = re.sub(r"%[^\n]*", "", bar).replace("|", " ").strip()
    token = re.compile(r"(s|[a-g](?:is|es)*)(\d+)(\.*)(?:\*(\d+(?:/\d+)?))?(?::([a-zA-Z0-9.+-]+))?(?:/([a-g](?:is|es)*))?")
    kinds = {"": "major", "m": "minor", "7": "dominant", "maj7": "major-seventh",
             "m7": "minor-seventh", "dim7": "diminished-seventh"}
    cursor = Fraction()
    harmonies = []
    def pitch(parent, name, spelling):
        element = ET.SubElement(parent, name)
        ET.SubElement(element, name + "-step").text = spelling[0].upper()
        alter = spelling.count("is") - spelling.count("es")
        if alter:
            ET.SubElement(element, name + "-alter").text = str(alter)
    for word in bar.split():
        match = token.fullmatch(word)
        if not match:
            raise mx.MusicError(f"Unsupported chordmode token: {word}; use explicit durations")
        root, base, dots, multiplier, suffix, bass = match.groups()
        duration = Fraction(4, int(base)) * sum((Fraction(1, 2**n) for n in range(len(dots)+1))) * Fraction(multiplier or 1)
        if root != "s":
            if (suffix or "") not in kinds:
                raise mx.MusicError(f"Unsupported chord kind: {suffix}")
            harmony = ET.Element("harmony")
            pitch(harmony, "root", root)
            ET.SubElement(harmony, "kind").text = kinds[suffix or ""]
            if bass:
                pitch(harmony, "bass", bass)
            ticks = cursor * divisions
            if ticks.denominator != 1:
                raise mx.MusicError("Chord offset cannot be represented in this measure's MusicXML divisions")
            if ticks:
                ET.SubElement(harmony, "offset").text = str(ticks.numerator)
            harmonies.append(harmony)
        cursor += duration
    if cursor != expected:
        raise mx.MusicError(f"Chord measure duration {cursor} != {expected}")
    return harmonies


def finish(project: Path) -> Path:
    project = project.resolve()
    current = state(project)
    if current.get("status") != "editing":
        raise mx.MusicError("Run make ai-begin before editing LilyPond")
    directory = Path(current["cycle"])
    if wf.digest(Path(current["input_source"])) != current["input_sha256"]:
        raise mx.MusicError("The MuseScore input changed during AI editing; review both versions before continuing")
    if wf.digest(project / "project.json") != current["config_sha256"] or wf.digest(project / "ly/global.ily") != current["global_sha256"]:
        raise mx.MusicError("Keep project metadata and global context unchanged during this session; edit context inline in each part")
    metadata = json.loads((directory / "baseline.json").read_text())
    if wf.digest(directory / "baseline.musicxml") != metadata["sha256"]:
        raise mx.MusicError("Session baseline was changed")
    root = mx.load(directory / "baseline.musicxml")
    config = wf.read_project(project)
    changes = {}
    for key in PARTS:
        info = config["parts"][key]
        bars = wf.read_bars(project, info)
        before = metadata["parts"][key]["bars"]
        if len(bars) != len(before):
            raise mx.MusicError("Measure insertion/deletion requires a new MuseScore export")
        changed = [i for i, (a, b) in enumerate(zip(before, bars)) if music_text(a) != music_text(b)]
        changes[key] = [i+1 for i in changed]
        if not changed:
            continue
        original_part = mx.part(root, metadata["parts"][key]["id"])
        for i in changed:
            measure = original_part.findall("measure")[i]
            unsupported = {x.tag for x in measure.findall("note/notations/*")
                           if x.tag not in {"slur", "tied", "articulations"}}
            if measure.findall("note/lyric"):
                unsupported.add("lyric")
            if unsupported:
                raise mx.MusicError(f"{key} measure {i+1}: cannot safely rewrite {', '.join(sorted(unsupported))}; keep this measure in MuseScore")
        # Ignore unsupported imported timed dynamics only in unchanged bars;
        # their exact XML is copied back, not taken from this temporary export.
        clean = []
        for i, bar in enumerate(bars):
            if i not in changed:
                bar = re.sub(r"\\after\s+\d+(?:\*\d+)?\s+-?\\[<>!]", "", bar)
            clean.append(bar)
        # python-ly turns a terminal \bar into an extra, empty measure.
        clean[-1] = re.sub(r'\\bar\s+"\|\."', '', clean[-1])
        text = '\\version "2.26.0"\n\\score { \\new Staff { \\clef "' + info["clef"] + '"\n' + '\n'.join(clean) + '\n} }\n'
        exported = wf.export_xml(text, directory / (key + ".musicxml"))
        target = mx.part(root, metadata["parts"][key]["id"])
        old_rows = mx.measures(target)
        new_rows = mx.measures(exported.find("part"))
        if len(new_rows) != len(old_rows):
            raise mx.MusicError(f"{key}: conversion changed the measure count")
        # An edit must not change following measures through inherited durations
        # or context. Dynamics in unchanged measures stay in original XML.
        for i, (a, b) in enumerate(zip(old_rows, new_rows)):
            if i not in changed and any(a[field] != b[field] for field in ["context", "expected", "extent", "notes"]):
                raise mx.MusicError(f"{key} measure {i+1}: edit/converter changed an unedited measure")
        old_measures = target.findall("measure")
        new_measures = exported.find("part").findall("measure")
        divisions = Fraction(1)
        for i, measure in enumerate(old_measures):
            divisions = Fraction(measure.findtext("attributes/divisions", str(divisions)))
            if i not in changed:
                continue
            replacement = copy.deepcopy(new_measures[i])
            replacement.set("number", measure.get("number", str(i+1)))
            attrs = replacement.find("attributes")
            if attrs is None:
                attrs = ET.Element("attributes")
                replacement.insert(0, attrs)
            # Explicit divisions allow independently generated and preserved
            # measures to coexist, including the next unchanged measure.
            generated_divisions = Fraction(new_measures[0].findtext("attributes/divisions"))
            if attrs.find("divisions") is None:
                ET.SubElement(attrs, "divisions").text = str(generated_divisions)
            for child in measure:
                if child.tag == "barline":
                    replacement.append(copy.deepcopy(child))
            if direction_commands(before[i]) == direction_commands(bars[i]):
                for child in list(replacement):
                    if child.tag == "direction":
                        replacement.remove(child)
                # Resolve each original direction's absolute measure onset,
                # then insert at cursor zero using the new divisions.
                original_position = Fraction()
                original_divisions = divisions
                saved = []
                for child in measure:
                    if child.tag == "note" and child.find("chord") is None and child.find("grace") is None:
                        original_position += Fraction(child.findtext("duration", "0")) / original_divisions
                    elif child.tag in {"backup", "forward"}:
                        original_position += (1 if child.tag == "forward" else -1) * Fraction(child.findtext("duration")) / original_divisions
                    elif child.tag == "direction":
                        direction = copy.deepcopy(child)
                        onset = original_position + Fraction(child.findtext("offset", "0")) / original_divisions
                        ticks = onset * generated_divisions
                        if ticks.denominator != 1:
                            raise mx.MusicError("Preserved direction offset is not representable after conversion")
                        offset = direction.find("offset")
                        if offset is None:
                            offset = ET.SubElement(direction, "offset")
                        offset.text = str(ticks.numerator)
                        saved.append(direction)
                for direction in reversed(saved):
                    replacement.insert(1, direction)
            target.remove(measure)
            target.insert(i, replacement)
            if i+1 < len(old_measures) and i+1 not in changed:
                following = old_measures[i+1]
                next_attrs = following.find("attributes")
                if next_attrs is None:
                    next_attrs = ET.Element("attributes")
                    following.insert(0, next_attrs)
                if next_attrs.find("divisions") is None:
                    ET.SubElement(next_attrs, "divisions").text = str(divisions)
    # Rebuild harmonies from the edited LilyPond stream. Untouched chord XML
    # stays byte-equivalent at element level, unless its owning measure changed.
    chord_info = {"file": "ly/chords.ily", "variable": "harmonies"}
    chord_bars = wf.read_bars(project, chord_info)
    first = mx.part(root, metadata["parts"]["violin1"]["id"])
    rows = mx.measures(first)
    if len(chord_bars) != len(rows):
        raise mx.MusicError("Chord measure count differs from the instrumental parts")
    divisions = Fraction(1)
    for i, (measure, row, bar) in enumerate(zip(first.findall("measure"), rows, chord_bars)):
        divisions = Fraction(measure.findtext("attributes/divisions", str(divisions)))
        if bar == metadata["chords"][i] and i+1 not in changes["violin1"]:
            continue
        for child in list(measure):
            if child.tag == "harmony":
                measure.remove(child)
        for harmony in reversed(xml_harmonies(bar, Fraction(row["expected"]), divisions)):
            measure.insert(1 if measure.find("attributes") is not None else 0, harmony)
    for part in root.findall("part"):
        errors = mx.validate(mx.measures(part))
        if errors:
            raise mx.MusicError("; ".join(errors))
    # Build all previews before publishing a new review file.
    for target in ["score", "parts", "midi"]:
        wf.build_arrangement(SimpleNamespace(project=project, target=target))
    draft = directory / "review-draft.musicxml"
    ET.indent(root)
    ET.ElementTree(root).write(draft, encoding="utf-8", xml_declaration=True)
    musescore.verify(draft, directory / "review-check")
    review = directory / "review.musicxml"
    shutil.copyfile(draft, review)
    shutil.copytree(project / "ly", directory / "finished-ly", dirs_exist_ok=True)
    wf.write_json(directory / "changes.json", changes)
    review_dir = wf.BUILD / project.name / "review"
    review_dir.mkdir(parents=True, exist_ok=True)
    pending = review_dir / "haruhikage.pending.musicxml"
    shutil.copyfile(review, pending)
    pending.replace(review_dir / "haruhikage.musicxml")
    current.update(status="complete", review=str(review), review_sha256=wf.digest(review),
                   finished_hashes={str(p.relative_to(project)): wf.digest(p) for p in (project / "ly").glob("*.ily")})
    wf.write_json(project / STATE, current)
    print(f"Open {review_dir / 'haruhikage.musicxml'} in MuseScore; snapshot: {review}")
    return review
