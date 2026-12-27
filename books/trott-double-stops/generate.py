"""Write the viola scores, both volumes and book.json from the violin scores in ly/violin."""
from pathlib import Path
import json
import re

HERE = Path(__file__).resolve().parent
NUMBERS = [f"1{i:02}" for i in range(1, 31)] + [f"2{i:02}" for i in range(1, 29)]
STEPS = "cdefgab"
SEMITONES = (0, 2, 4, 5, 7, 9, 11)
ACCIDENTALS = {"eses": -2, "es": -1, "": 0, "is": 1, "isis": 2}
# Strings, comments and commands stay as they are; everything else that looks like a note moves.
TOKEN = re.compile(r"""(?P<keep>"[^"]*"|%[^\n]*|\\clef\ \w+|\\[A-Za-z]+)
                     | (?<![A-Za-z])(?P<step>[a-g])(?P<sign>isis|eses|is|es)?(?P<octave>'*|,*)(?![A-Za-z])""", re.X)
# Studies that open a page, so that none of them needs a page turn.
OPENERS = {"105", "108", "110", "111", "112", "113", "115", "116", "117", "118", "119", "120", "122", "123", "125",
           "126", "127", "128", "129", "130", "202", "203", "205", "206", "207", "208", "210", "211", "212", "213",
           "214", "216", "217", "218", "219", "220", "221", "222", "223", "224", "225", "226", "227", "228"}
HEADING = "In the first eight exercises one of the two notes is invariably an open string. " \
          "Do not lift fingers until necessary."


def fifth_down(step, sign, octave):
    """A note a perfect fifth lower; octave counts from c = 0."""
    place = STEPS.index(step) - 4
    low = STEPS[place % 7]
    wanted = SEMITONES[STEPS.index(step)] + ACCIDENTALS[sign] - 7
    alter = wanted - SEMITONES[place % 7] - 12 * (place // 7)
    return low, next(k for k, v in ACCIDENTALS.items() if v == alter), octave + place // 7


def viola(source):
    in_key = False

    def move(match):
        nonlocal in_key
        if match["keep"]:
            in_key = match["keep"] == r"\key"
            return {r"\clef treble": r"\clef alto"}.get(match["keep"], match["keep"])
        marks = match["octave"]
        step, sign, octave = fifth_down(match["step"], match["sign"] or "", marks.count("'") - marks.count(","))
        if in_key:
            in_key = False
            return step + sign
        return step + sign + ("'" * octave if octave >= 0 else "," * -octave)

    return TOKEN.sub(move, source.replace('"violin-', '"viola-'))


def volume(instrument):
    includes = "\n".join(rf'\include "ly/{instrument}/{n}.ily"' for n in NUMBERS)
    parts = []
    for number in NUMBERS:
        if number == "101":
            parts.append(rf'\bookHeading "Book One" "{HEADING}"')
        if number == "201":
            parts.append('\\pageBreak\n\\bookHeading "Book Two" "First Position"')
        elif number in OPENERS:
            parts.append("\\pageBreak")
        name = f"{instrument}-{number}"
        lower = f'"{name}-lower"' in (HERE / "ly" / instrument / f"{number}.ily").read_text()
        staff = rf'\new Staff << \new Voice \"{name}" \new Voice \"{name}-lower" >>' if lower else rf'\new Staff \"{name}"'
        # No. 30 fits its page only with a fixed number of lines.
        layout = "\n  \\layout { system-count = #11 }" if number == "130" else "" if number != "227" else r"""
  % The slurs run from the whole notes to the last note of the other voice.
  \layout {
    \context { \Voice \remove Slur_engraver }
    \context { \Staff \consists Slur_engraver }
  }"""
        parts.append(f'\\score {{\n  {staff}\n  \\header {{ number = "{int(number[1:])}" }}{layout}\n}}')
    body = "\n\n".join(parts)
    (HERE / f"{instrument}.ly").write_text(rf"""\version "2.24.4"
\include "../shared/solo.ily"
\include "layout.ily"

{includes}

{body}
""")


def main():
    (HERE / "ly/viola").mkdir(exist_ok=True)
    for number in NUMBERS:
        source = (HERE / "ly/violin" / f"{number}.ily").read_text()
        (HERE / "ly/viola" / f"{number}.ily").write_text(viola(source))
    for instrument in ("violin", "viola"):
        volume(instrument)
    book = {"build": "trott", "composer": "Josephine Trott",
            "editors": {"violin": "据 G. Schirmer 版重排", "viola": "据 G. Schirmer 小提琴版移低五度"},
            "scores": {n: {"title": f"Trott Book {'I' * int(n[0])} · No. {int(n[1:])}",
                           "file": f"book-{n[0]}/{n[1:]}"} for n in NUMBERS}}
    (HERE / "book.json").write_text(json.dumps(book, ensure_ascii=False, indent=1) + "\n")


if __name__ == "__main__":
    main()
