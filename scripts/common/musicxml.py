"""MusicXML musical comparison, independent of engraving coordinates."""
from __future__ import annotations

from collections import Counter
from fractions import Fraction
from pathlib import Path
import copy
import xml.etree.ElementTree as ET


class MusicError(ValueError):
    pass


def load(path: Path) -> ET.Element:
    root = ET.parse(path).getroot()
    if root.tag != "score-partwise":
        raise MusicError("Use uncompressed, partwise .musicxml (export it from MuseScore first).")
    return root


def part(root: ET.Element, identifier: str) -> ET.Element:
    result = root.find(f"part[@id='{identifier}']")
    if result is None:
        raise MusicError(f"Unknown part {identifier}")
    return result


def fraction(value: str | None) -> Fraction:
    return Fraction(value or "0")


def tree_value(element: ET.Element) -> tuple:
    """Ignore layout/style attributes, retaining musical identity."""
    return (element.tag, (element.text or "").strip(),
            tuple((k, v) for k, v in sorted(element.attrib.items())
                  if k in {"type", "number", "actual", "normal", "use-symbols"}),
            tuple(tree_value(child) for child in element))


def measures(element: ET.Element) -> list[dict]:
    """Use rational quarter-note units; honor voices, backup, offsets and chords."""
    divisions = Fraction(1)
    context: dict[str, tuple] = {}
    meter = Fraction(4)
    rows = []
    for measure in element.findall("measure"):
        position = Fraction(0)
        last_onset = Fraction(0)
        ends: dict[tuple, Fraction] = {}
        notes, harmony, directions = [], [], []
        for event in measure:
            if event.tag == "attributes":
                if event.find("divisions") is not None:
                    divisions = fraction(event.findtext("divisions"))
                    if divisions <= 0:
                        raise MusicError("MusicXML divisions must be positive")
                for child in event:
                    if child.tag in {"key", "time", "clef", "transpose"}:
                        normalized = copy.deepcopy(child)
                        normalized.attrib.pop("number", None)
                        context[child.tag + child.get("number", "1")] = tree_value(normalized)
                    if child.tag == "time":
                        beats = child.findall("beats")
                        types = child.findall("beat-type")
                        if len(beats) != len(types) or not beats:
                            raise MusicError("Unmetered excerpt exchange is not supported")
                        meter = sum((sum(Fraction(x) for x in (b.text or "").split("+"))
                                     * 4 / fraction(t.text) for b, t in zip(beats, types)), Fraction())
            elif event.tag in {"backup", "forward"}:
                position += (1 if event.tag == "forward" else -1) * fraction(event.findtext("duration")) / divisions
                if position < 0:
                    raise MusicError(f"Negative MusicXML cursor in measure {measure.get('number')}")
            elif event.tag == "note":
                grace = event.find("grace") is not None
                duration = Fraction() if grace else fraction(event.findtext("duration")) / divisions
                chord = event.find("chord") is not None
                onset = last_onset if chord else position
                if not chord:
                    last_onset = onset
                    position += duration
                voice = (event.findtext("staff", "1"), event.findtext("voice", "1"))
                pitch = event.find("pitch")
                identity = (pitch.findtext("step"), str(fraction(pitch.findtext("alter"))), pitch.findtext("octave")) if pitch is not None else ("rest",) if event.find("rest") is not None else ("unpitched", tree_value(event.find("unpitched")))
                notes.append({"voice": voice, "onset": str(onset), "duration": str(duration),
                              "pitch": identity, "grace": grace,
                              "ties": tuple(sorted(x.get("type", "") for x in event.findall("tie"))),
                              "slurs": tuple(sorted((x.get("type", ""), x.get("number", "1"))
                                                    for x in event.findall("notations/slur"))),
                              "articulations": tuple(tree_value(x) for x in event.findall("notations/articulations")),
                              "tuplets": tuple(tree_value(x) for x in event.findall("time-modification"))})
                ends[voice] = max(ends.get(voice, Fraction()), onset + duration)
            elif event.tag == "harmony":
                harmony.append((str(position + fraction(event.findtext("offset")) / divisions),
                                tuple(tree_value(x) for x in event if x.tag in {"root", "kind", "bass", "inversion", "degree"})))
            elif event.tag == "direction":
                onset = position + fraction(event.findtext("offset")) / divisions
                for container in event.findall("direction-type"):
                    for child in container:
                        if child.tag in {"dynamics", "wedge", "metronome", "words", "rehearsal"}:
                            directions.append((str(onset), event.findtext("voice", "1"), tree_value(child)))
                sound = event.find("sound")
                if sound is not None and sound.get("tempo"):
                    directions.append((str(onset), "tempo", sound.get("tempo")))
        rows.append({"number": measure.get("number"), "context": copy.deepcopy(context),
                     "expected": str(meter), "extent": str(max(ends.values(), default=position)),
                     "implicit": measure.get("implicit") == "yes", "notes": notes,
                     "harmony": harmony, "directions": directions})
    return rows


def validate(rows: list[dict]) -> list[str]:
    errors = []
    for row in rows:
        extent, expected = Fraction(row["extent"]), Fraction(row["expected"])
        if extent > expected or (extent != expected and not row["implicit"]):
            errors.append(f"measure {row['number']}: duration {extent}, expected {expected}")
        for note in row["notes"]:
            if Fraction(note["duration"]) <= 0 and not note["grace"]:
                errors.append(f"measure {row['number']}: nonpositive note duration")
    return errors


def compare(left: list[dict], right: list[dict], *, include_harmony: bool = True) -> list[str]:
    differences = []
    if len(left) != len(right):
        differences.append(f"measure count: {len(left)} -> {len(right)}")
    fields = ["context", "expected", "extent", "notes", "directions"]
    if include_harmony:
        fields.append("harmony")
    for a, b in zip(left, right):
        for key in fields:
            if a[key] != b[key]:
                differences.append(f"measure {a['number']}: {key} changed")
    return differences


def extract(root: ET.Element, identifier: str, start: int, end: int, *, harmonies: bool = True) -> ET.Element:
    source = part(root, identifier)
    source_measures = source.findall("measure")
    if not 1 <= start <= end <= len(source_measures):
        raise MusicError("Excerpt range is outside the source part")
    result = ET.Element("score-partwise", {"version": root.get("version", "3.0")})
    listing = ET.SubElement(result, "part-list")
    descriptor = root.find(f"part-list/score-part[@id='{identifier}']")
    listing.append(copy.deepcopy(descriptor))
    target = ET.SubElement(result, "part", {"id": identifier})
    inherited: dict[tuple, ET.Element] = {}
    for measure in source_measures[:start]:
        for attributes in measure.findall("attributes"):
            for child in attributes:
                inherited[(child.tag, child.get("number", ""))] = copy.deepcopy(child)
    for index, measure in enumerate(source_measures[start - 1:end], 1):
        new = copy.deepcopy(measure)
        new.set("number", str(index))
        if index == 1:
            attrs = new.find("attributes")
            if attrs is None:
                attrs = ET.Element("attributes")
                new.insert(0, attrs)
            keys = {(x.tag, x.get("number", "")) for x in attrs}
            for key, value in inherited.items():
                if key not in keys:
                    attrs.append(value)
        for child in list(new):
            if child.tag == "print" or (child.tag == "harmony" and not harmonies):
                new.remove(child)
        target.append(new)
    return result


def boundary_errors(rows: list[dict]) -> list[str]:
    """Require closed phrases instead of silently dropping crossing ties/slurs."""
    ties, slurs = Counter(), Counter()
    errors = []
    for row in rows:
        for note in row["notes"]:
            key = (tuple(note["voice"]), tuple(note["pitch"]))
            for action in ("stop", "start"):
                if action in note["ties"]:
                    if action == "stop" and ties[key] == 0:
                        errors.append("incoming tie crosses excerpt boundary; expand the range")
                    ties[key] += 1 if action == "start" else -1
            for action, number in sorted(note["slurs"], key=lambda x: x[0] != "stop"):
                key2 = (tuple(note["voice"]), number)
                if action == "stop" and slurs[key2] == 0:
                    errors.append("incoming slur crosses excerpt boundary; expand the range")
                slurs[key2] += 1 if action == "start" else -1 if action == "stop" else 0
    if any(x > 0 for x in ties.values()):
        errors.append("outgoing tie crosses excerpt boundary; expand the range")
    if any(x > 0 for x in slurs.values()):
        errors.append("outgoing slur crosses excerpt boundary; expand the range")
    return list(dict.fromkeys(errors))


def fill_compound_beams(part: ET.Element, rows: list[dict]) -> None:
    """Supply missing eighth/sixteenth groups in a single-voice 6/8 part.

    MuseScore treats absent beam tags as separate flags when the input
    advertises explicit beams, including in measures written by python-ly.
    """
    def beam(group):
        if len(group) < 2 or any(note.find("beam") is not None for note in group):
            return
        for i, note in enumerate(group):
            before = next((j for j, child in enumerate(note)
                           if child.tag in {"notations", "lyric", "play", "listen"}), len(note))
            primary = "begin" if i == 0 else "end" if i == len(group)-1 else "continue"
            marks = [primary]
            if note.findtext("type") == "16th":
                left = i > 0 and group[i-1].findtext("type") == "16th"
                right = i+1 < len(group) and group[i+1].findtext("type") == "16th"
                if left or right:
                    marks.append("continue" if left and right else "end" if left else "begin")
                else:
                    marks.append("forward hook" if i == 0 else "backward hook")
            for j, value in enumerate(marks):
                tag = ET.Element("beam", number=str(j+1))
                tag.text = value
                note.insert(before+j, tag)

    meter = None
    for bar, row in zip(part.findall("measure"), rows):
        time = bar.find("attributes/time")
        if time is not None:
            meter = time.findtext("beats"), time.findtext("beat-type")
        if meter != ("6", "8") or any(n["grace"] or n["tuplets"] for n in row["notes"]):
            continue
        group = []
        for note, event in zip(bar.findall("note"), row["notes"]):
            short = note.find("pitch") is not None and note.findtext("type") in {"eighth", "16th"}
            if not short or fraction(event["onset"]) == Fraction(3, 2):
                beam(group)
                group = []
            if short:
                group.append(note)
        beam(group)


def strip_redundant_accidentals(root: ET.Element) -> None:
    """For single-voice string parts, track implied pitches by staff and octave."""
    for part in root.findall("part"):
        signature = {}
        for measure in part.findall("measure"):
            current = {}
            for event in measure:
                fifths = event.findtext("key/fifths")
                if fifths is not None:
                    count = int(fifths)
                    order = "FCGDAEB" if count > 0 else "BEADGCF"
                    signature = dict.fromkeys(order[:abs(count)], 1 if count > 0 else -1)
                    current.clear()
                pitch = event.find("pitch")
                if pitch is None:
                    continue
                step = pitch.findtext("step")
                key = (event.findtext("staff", "1"), step, pitch.findtext("octave"))
                alter = fraction(pitch.findtext("alter"))
                accidental = event.find("accidental")
                if accidental is not None and alter == current.get(key, signature.get(step, 0)):
                    event.remove(accidental)
                current[key] = alter
