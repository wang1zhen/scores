"""Chapter 4: scales of varied length in groups of five, seven and nine notes.

Every exercise is a C-major scale that rises stepwise from its start and falls
again; the length depends on the group:
  five      s .. s+25, back down to s+1      (2 lines of 25)
  seven 1/2 s .. s+24, back down to s        (21 + 28)
  seven 3   s .. s+28, back down to s+1      (28 + 28)
  nine      s+1, s, s+1 .. s+26, down to s   (27 + 27)
The footnote examples (violin, viola) are scale degrees 3-8-4 of E and A major.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, semitones, systems  # noqa: E402

FOLDER = "04-scales-varied-length-groups"


def five(s):
    return [s + i for i in range(26)] + [s + i for i in range(24, 0, -1)], [25, 25]


def seven(s):
    return [s + i for i in range(25)] + [s + i for i in range(23, -1, -1)], [21, 28]


def seven_long(s):
    return [s + i for i in range(29)] + [s + i for i in range(27, 0, -1)], [28, 28]


def nine(s):
    return [s + 1, s] + [s + i for i in range(1, 27)] + [s + i for i in range(25, -1, -1)], [27, 27]


FILES = [("002-five-1.ly", five, 0), ("003-five-2.ly", five, 1),
         ("006-seven-1.ly", seven, 0), ("007-seven-2.ly", seven, 1), ("008-seven-3.ly", seven_long, 0),
         ("010-nine-1.ly", nine, 0), ("011-nine-2.ly", nine, 1), ("012-nine-3.ly", nine, 2)]
LOWEST = {"01-violin": "a3", "02-viola": "d3", "03-cello": "d2"}
# Footnote example: tonic, and the ordinal of its first (third-degree) note.
EXAMPLE = {"01-violin": ("e5", "g6"), "02-viola": ("a5", "c6")}
MAJOR = [0, 2, 4, 5, 7, 9, 11]


def check() -> list[str]:
    errors = []
    for inst, low in LOWEST.items():
        folder = BOOK / "ly" / inst / FOLDER
        for name, rule, offset in FILES:
            lines = systems(folder / name)
            pitches, lengths = rule(ordinal(low) + offset)
            where = f"{inst} Ch 4 {name}"
            if [len(line) for line in lines] != lengths:
                errors.append(f"{where}: notes per line {[len(line) for line in lines]}, expected {lengths}")
            notes = [n for line in lines for n in line]
            if [o for o, _ in notes] != pitches:
                errors.append(f"{where}: pitches differ from the scale rule")
            if any(alt for _, alt in notes):
                errors.append(f"{where}: accidental in a C-major exercise")
        if inst in EXAMPLE:
            tonic, first = EXAMPLE[inst]
            lines = systems(folder / "004-five-example.ly")
            notes = lines[0] if len(lines) == 1 else []
            start = ordinal(first)
            wanted = [start + d for d in (0, 1, 2, 3, 4, 5, 4, 3, 2, 1)]
            if [o for o, _ in notes] != wanted:
                errors.append(f"{inst} Ch 4 example: letters differ from degrees 3-8-4")
                continue
            base = semitones((ordinal(tonic), 0))
            for o, alt in notes:
                degree = (o - ordinal(tonic)) % 7
                if (semitones((o, alt)) - base) % 12 != MAJOR[degree]:
                    errors.append(f"{inst} Ch 4 example: {o}/{alt} is not in the major key")
            if semitones(notes[5]) - semitones(notes[4]) != 1:
                errors.append(f"{inst} Ch 4 example: the two highest notes are not a half-step")
    return errors
