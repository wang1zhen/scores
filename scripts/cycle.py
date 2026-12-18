"""MusicXML-led, loss-checked quartet editing sessions."""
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

from .common import musicxml as mx, musescore
from . import workflow as wf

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


def restore_barline_stop(measure: ET.Element, bar: str) -> None:
    # python-ly attaches <> \! to the onset of the preceding note. On a
    # dotted half in 6/8 this collapses the whole hairpin to zero length.
    if not re.search(r"<>\s*\\!\s*\|?\s*$", music_text(bar)):
        return
    stops = [d for d in measure.findall("direction")
             if d.find("direction-type/wedge[@type='stop']") is not None]
    if not stops:
        raise mx.MusicError("Missing hairpin stop at the end of the measure")
    stop = stops[-1]
    measure.remove(stop)
    measure.insert(next((i for i, child in enumerate(measure) if child.tag == "barline"),
                        len(measure)), stop)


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
    saved = project / "musescore" / f"{project.name}.musicxml"
    if saved.is_file() and (not previous or wf.digest(saved) == previous.get("review_sha256")):
        return saved
    if previous:
        raise mx.MusicError("Missing last review. Restore it or supply a new export with SOURCE=...")
    config = wf.read_project(project)
    if "musescore" in config:
        native = project / config["musescore"]
        directory = wf.BUILD / project.name / "import" / wf.digest(native)
        export = directory / "quartet.musicxml"
        musescore.execute(["-o", str(export), str(native)], directory)
        return export
    raise mx.MusicError(f"Export MuseScore to {incoming} or pass SOURCE=...")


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
    config = wf.read_project(project)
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
    # Read downbeat rehearsal marks separately. musicxml2ly embeds markups
    # in the violin line, where python-ly cannot safely round-trip them.
    conversion_source = directory / "input.musicxml"
    sections = {}
    for n, row in enumerate(rows[0], 1):
        labels = [d[2][1] for d in row["directions"]
                  if d[0] == "0" and d[2][0] == "rehearsal"]
        if len(labels) == 1 and labels[0] and "\n" not in labels[0]:
            sections[n] = labels[0]
    if sections:
        played = copy.deepcopy(root)
        for n, measure in enumerate(played.find("part").findall("measure"), 1):
            if n in sections:
                remove_section(measure, sections[n])
        conversion_source = directory / "unmarked.musicxml"
        ET.ElementTree(played).write(conversion_source, encoding="utf-8", xml_declaration=True)
    converted = wf.convert(conversion_source, directory / "import.ly")
    names = re.findall(r"(?m)^(Part\w+VoiceOne)\s*=\s*\{", converted)
    all_voices = re.findall(r"(?m)^(Part\w+Voice(?:One|Two|Three|Four))\s*=", converted)
    if len(names) != len(source_parts) or len(all_voices) != len(names):
        raise mx.MusicError("One musical voice per instrument is required; multiple voices are not safely convertible")
    # The engraved edition stays intact. Previews now follow the imported voices.
    config.pop("edition", None)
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
    (staged / "ly/global.ily").write_text('\\version "2.24.4"\nglobal = {}\n')
    chord_part = source_parts[0]
    if any(r["harmony"] for part in rows[1:] for r in part):
        raise mx.MusicError("Keep the shared chord symbols in Violin I only")
    chords = wf.harmony_bars(chord_part)
    for n, label in sections.items():
        chords[n - 1] = f"% @section {label}\n  {chords[n - 1]}"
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
    manual_source = source
    if str(source) == previous.get("review") and Path(previous["manual_source"]).is_file():
        manual_source = Path(previous["manual_source"])
    wf.write_json(project / STATE, {"status": "editing", "cycle": str(directory),
                  "input_source": str(source), "input_sha256": wf.digest(source),
                  "manual_source": str(manual_source), "manual_sha256": wf.digest(manual_source),
                  "inbox_sha256": wf.digest(incoming) if incoming.exists() else None,
                  "config_sha256": wf.digest(project / "project.json"),
                  "global_sha256": wf.digest(project / "ly/global.ily")})
    print(f"Imported {source}; edit {project / 'ly'} then run make ai-finish PROJECT={project.name}")
    return directory


def xml_harmonies(bar: str, expected: Fraction, divisions: Fraction) -> list[ET.Element]:
    """Strict subset of chordmode, preserving slash bass and exact onset."""
    bar = re.sub(r"%[^\n]*", "", bar).replace("|", " ").strip()
    token = re.compile(r"(s|[a-g](?:is|es)*)(\d+)(\.*)(?:\*(\d+(?:/\d+)?))?(?::([a-zA-Z0-9.+-]+))?(?:/([a-g](?:is|es)*))?")
    kinds = {"": "major", "m": "minor", "7": "dominant", "maj7": "major-seventh",
             "m7": "minor-seventh", "dim7": "diminished-seventh",
             "m7.5-": "half-diminished", "1.3.5.9": "major"}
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
            if suffix == "1.3.5.9":
                degree = ET.SubElement(harmony, "degree")
                ET.SubElement(degree, "degree-value").text = "9"
                ET.SubElement(degree, "degree-alter").text = "0"
                ET.SubElement(degree, "degree-type").text = "add"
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


def remove_section(measure, label):
    for direction in measure.findall("direction"):
        for kind in direction.findall("direction-type"):
            for mark in kind.findall("rehearsal"):
                if (mark.text or "").strip() == label:
                    kind.remove(mark)
                    if not len(kind):
                        direction.remove(kind)
                    if direction.find("direction-type") is None and direction.find("sound") is None:
                        measure.remove(direction)
                    return


def quartet_layout(root, display_title):
    """Turn the two-staff transcription layout into a quartet with rehearsal marks."""
    title = root.find("work/work-title")
    if title is not None and not title.text:
        title.text = display_title
    listing = root.find("part-list")
    # The original bracket and page breaks apply only to the two violin staves.
    stop = listing.find("part-group[@type='stop']")
    if stop is not None and list(listing).index(stop) == 3:
        listing.remove(stop)
        listing.append(stop)
    for credit in list(root.findall("credit")):
        if (credit.findtext("credit-words") or "").isdigit():
            root.remove(credit)
    instruments = [("Violin", 41), ("Violin", 41), ("Viola", 42), ("Violoncello", 43)]
    for descriptor, (name, program) in zip(listing.findall("score-part"), instruments):
        part_name = descriptor.find("part-name")
        part_name.text = part_name.text.removesuffix(" (TBD)")
        instrument = descriptor.find("score-instrument")
        if instrument is None:
            instrument = ET.SubElement(descriptor, "score-instrument", id=descriptor.get("id") + "-I1")
        if descriptor.find("midi-instrument") is None:
            # Retain the ID referenced by the original notes.
            instrument[:] = []
            ET.SubElement(instrument, "instrument-name").text = name
            ET.SubElement(instrument, "instrument-sound").text = "strings." + name.lower()
            ET.SubElement(instrument, "solo")
            midi = ET.SubElement(descriptor, "midi-instrument", id=instrument.get("id"))
            ET.SubElement(midi, "midi-program").text = str(program)
    for measure in root.findall("part/measure"):
        for layout in measure.findall("print"):
            measure.remove(layout)


def update_sections(first, old, new):
    for n, measure in enumerate(first.findall("measure"), 1):
        if n in old and old[n] == new.get(n) and any(
                (mark.text or "").strip() == old[n]
                for mark in measure.findall("direction/direction-type/rehearsal")):
            continue  # Preserve simultaneous dynamics, mark order and formatting.
        if n in old:
            remove_section(measure, old[n])
        if n not in new:
            continue
        label = new[n]
        direction = ET.Element("direction", placement="above")
        kind = ET.SubElement(direction, "direction-type")
        ET.SubElement(kind, "rehearsal", enclosure="rectangle").text = label
        position = next((j for j, child in enumerate(measure)
                         if child.tag not in {"print", "attributes"}), len(measure))
        measure.insert(position, direction)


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
        # python-ly cannot parse timed dynamics. An exact repeat of an imported
        # bar is safe only if the destination already has the same directions
        # at the same offsets. Keep that XML, never synthesize an edited \after.
        old_rows = mx.measures(original_part)
        repeats = {}
        clean = []
        for i, bar in enumerate(bars):
            if i not in changed:
                # musicxml2ly 2.26 renders a metronome as nested markup.
                # Strip only in the scratch export of an untouched measure.
                bar = re.sub(r"\\tweak\s+direction\s+#UP\s+\\tempo\s+\\markup\s+"
                             r"\\normal-text\s+\\concat\s+\{[^|]*?\\rhythm\s+\{[^{}]*\}"
                             r"[^{}|]*\}\s*\}", "", bar)
            elif r"\after" in bar:
                for j, original in enumerate(before):
                    if bar == original and all(old_rows[i][f] == old_rows[j][f]
                                               for f in ("directions", "context", "expected")):
                        repeats[i] = j
                        break
                else:
                    raise mx.MusicError(f"{key} measure {i+1}: python-ly cannot export edited \\after dynamics")
            if i not in changed or i in repeats:
                bar = re.sub(r"\\after\s+\d+(?:\*\d+)?\s+[-_^]?\\(?:[<>!]|[pf]+\b|m[pf]\b)", "", bar)
            clean.append(bar)
        # python-ly turns a terminal \bar into an extra, empty measure.
        clean[-1] = re.sub(r'\\bar\s+"\|\."', '', clean[-1])
        text = '\\version "2.24.4"\n\\score { \\new Staff { \\clef "' + info["clef"] + '"\n' + '\n'.join(clean) + '\n} }\n'
        exported = wf.export_xml(text, directory / (key + ".musicxml"))
        target = mx.part(root, metadata["parts"][key]["id"])
        new_rows = mx.measures(exported.find("part"))
        if len(new_rows) != len(old_rows):
            raise mx.MusicError(f"{key}: conversion changed the measure count")
        # An edit must not change following measures through inherited durations
        # or context. Dynamics in unchanged measures stay in original XML.
        for i, (a, b) in enumerate(zip(old_rows, new_rows)):
            if i in repeats and b["notes"] != old_rows[repeats[i]]["notes"]:
                raise mx.MusicError(f"{key} measure {i+1}: repeat changed during conversion")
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
            if i in repeats or direction_commands(before[i]) == direction_commands(bars[i]):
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
            else:
                restore_barline_stop(replacement, bars[i])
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
            position = next((j for j, child in enumerate(measure)
                             if child.tag not in {"print", "attributes"}), len(measure))
            measure.insert(position, harmony)
    sections = wf.section_labels(chord_bars)
    if sections and root.find("part-list/score-part/midi-instrument") is None:
        quartet_layout(root, config.get("display_title", config["title"]))
    update_sections(first, wf.section_labels(metadata["chords"]), sections)
    mx.strip_redundant_accidentals(root)
    explicit_beams = root.find("identification/encoding/supports[@element='beam'][@type='yes']")
    for part in root.findall("part"):
        rows = mx.measures(part)
        errors = mx.validate(rows)
        if errors:
            raise mx.MusicError("; ".join(errors))
        if sections and explicit_beams is not None:
            mx.fill_compound_beams(part, rows)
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
    published = review_dir / f"{project.name}.musicxml"
    pending = published.with_suffix(".pending.musicxml")
    shutil.copyfile(review, pending)
    pending.replace(published)
    current.update(status="complete", review=str(review), review_sha256=wf.digest(review),
                   finished_hashes={str(p.relative_to(project)): wf.digest(p) for p in (project / "ly").glob("*.ily")})
    wf.write_json(project / STATE, current)
    print(f"Open {published} in MuseScore; snapshot: {review}")
    return review
