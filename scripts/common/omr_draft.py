"""Turn OMR MusicXML pages into compact LilyPond drafts, one bar per line.

usage: python -m scripts.common.omr_draft PAGE.musicxml[:FIRST-LAST] ...

The draft is a starting point for proofreading against the scan. Bars whose
length differs from the time signature are flagged with "!!".
"""
from __future__ import annotations

from fractions import Fraction
import sys
import xml.etree.ElementTree as ET

TYPES = {"whole": 1, "half": 2, "quarter": 4, "eighth": 8, "16th": 16, "32nd": 32, "64th": 64}
ALTER = {-2: "eses", -1: "es", 0: "", 1: "is", 2: "isis"}
MARKS = {"staccato": r"\staccato", "accent": r"\accent", "tenuto": r"\tenuto",
         "staccatissimo": r"\staccatissimo", "strong-accent": r"\marcato",
         "trill-mark": r"\trill", "fermata": r"\fermata"}


def pitch(note: ET.Element) -> str:
    if note.find("rest") is not None:
        return "r"
    node = note.find("pitch")
    octave = int(node.findtext("octave"))
    alter = int(float(node.findtext("alter", "0")))
    name = node.findtext("step").lower() + ALTER[alter]
    return name + ("'" * (octave - 3) if octave >= 3 else "," * (3 - octave))


def bar_text(measure: ET.Element) -> tuple[str, Fraction]:
    groups: list[list[ET.Element]] = []
    for note in measure.iter("note"):
        if note.find("chord") is not None and groups:
            groups[-1].append(note)
        else:
            groups.append([note])
    out, total, last, ratio, grace = [], Fraction(0), None, None, False
    for group in groups:
        head = group[0]
        number = TYPES[head.findtext("type", "quarter")]
        dots = len(head.findall("dot"))
        is_grace = head.find("grace") is not None
        modification = head.find("time-modification")
        now = None if modification is None or is_grace else (
            int(modification.findtext("actual-notes")), int(modification.findtext("normal-notes")))
        if grace and not is_grace:
            out.append("}")
            last = None
        if now != ratio:
            if ratio:
                out.append("}")
            if now:
                out.append(rf"\tuplet {now[0]}/{now[1]} {{")
            ratio = now
        if is_grace and not grace:
            out.append(r"\grace {")
            last = None
        grace = is_grace
        names = [pitch(note) for note in group]
        text = names[0] if len(names) == 1 else "<" + " ".join(names) + ">"
        value = str(number) + "." * dots
        if value != last:
            text += value
            last = value
        if not is_grace:
            length = Fraction(1, number) * (2 - Fraction(1, 2 ** dots))
            total += length * Fraction(now[1], now[0]) if now else length
        tags = {node.tag for note in group for node in note.iter()}
        text += "".join(mark for tag, mark in MARKS.items() if tag in tags)
        if any(node.get("type") == "start" for note in group for node in note.iter("tie")):
            text += "~"
        slurs = [node.get("type") for note in group for node in note.iter("slur")]
        text += ")" * slurs.count("stop") + "(" * slurs.count("start")
        out.append(text)
    if grace:
        out.append("}")
    if ratio:
        out.append("}")
    return " ".join(out), total


def main() -> None:
    bar, expected = 0, None
    for argument in sys.argv[1:]:
        path, _, span = argument.partition(":")
        first, last = (int(x) for x in span.split("-")) if span else (1, 10 ** 6)
        for index, measure in enumerate(ET.parse(path).getroot().iter("measure"), 1):
            time = measure.find("attributes/time")
            if time is not None:
                expected = Fraction(int(time.findtext("beats")), int(time.findtext("beat-type")))
            if not first <= index <= last:
                continue
            bar += 1
            system = " <" if measure.find("print[@new-system='yes']") is not None else ""
            music, total = bar_text(measure)
            flag = "" if total == expected else f" !! {total}"
            print(f"  {music} | % {bar} [{index}]{system}{flag}")


if __name__ == "__main__":
    main()
