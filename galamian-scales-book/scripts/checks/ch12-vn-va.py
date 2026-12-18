"""Chapter 12 (violin and viola): the chromatic scale.

Every printed line has 24 notes (two bars of twelve) moving by half-steps in
one direction; a closing whole note continues the step.  Ascending lines are
spelled with sharps and descending lines with flats (naturals where the step
is diatonic: E-F, B-C), as in the violin source.  The viola part is the violin
part a fifth lower, with the original B-flats and C-flats retained.  Plan per file: (start, direction, closing whole note).
In one position: I from the open G (viola C) and back, then the same from A
and from B (II).  On one string: G string (viola C) and E string (viola A),
two octaves each.  Four-octave scale: G3-G7 (viola C3-C7).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, semitones, systems  # noqa: E402

FOLDER = "12-chromatic-scale"
SHARP = [(0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (3, 0), (3, 1), (4, 0), (4, 1), (5, 0), (5, 1), (6, 0)]
FLAT = [(0, 0), (1, -1), (1, 0), (2, -1), (2, 0), (3, 0), (4, -1), (4, 0), (5, -1), (5, 0), (6, -1), (6, 0)]
# file: list of lines (start note, +1/-1, whole note at the end)
PLAN = {
    "01-violin": {
        "001-in-one-position.ly": [("g3", 1, 0), ("g5", -1, 0), ("a3", 1, 0), ("a5", -1, 0),
                                   ("b3", 1, 0), ("b5", -1, 1)],
        "002-on-one-string.ly": [("g3", 1, 0), ("g5", -1, 1), ("e5", 1, 0), ("e7", -1, 1)],
        "003-four-octave-scale.ly": [("g3", 1, 0), ("g5", 1, 0), ("g7", -1, 0), ("g5", -1, 1)],
    },
    "02-viola": {
        "001-in-one-position.ly": [("c3", 1, 0), ("c5", -1, 0), ("d3", 1, 0), ("d5", -1, 0),
                                   ("e3", 1, 0), ("e5", -1, 1)],
        "002-on-one-string.ly": [("c3", 1, 0), ("c5", -1, 1), ("a4", 1, 0), ("a6", -1, 1)],
        "003-four-octave-scale.ly": [("c3", 1, 0), ("c5", 1, 0), ("c7", -1, 0), ("c5", -1, 1)],
    },
}
RANGE = {"01-violin": ("g3", "g7"), "02-viola": ("c3", "c7")}


def spelled(semi: int, step: int) -> tuple[int, int]:
    """The note `semi` semitones above C0, spelled with sharps (step +1) or flats."""
    deg, alt = (SHARP if step > 0 else FLAT)[semi % 12]
    return (semi // 12 * 7 + deg, alt)


def check() -> list[str]:
    errors = []
    for inst, files in PLAN.items():
        for name, plan in files.items():
            path = BOOK / "ly" / inst / FOLDER / name
            if not path.exists():
                errors.append(f"{inst} Ch 12: {name} missing")
                continue
            lines = systems(path)
            if len(lines) != len(plan):
                errors.append(f"{inst} Ch 12 {name}: expected {len(plan)} lines, found {len(lines)}")
                continue
            for k, (notes, (start, step, whole)) in enumerate(zip(lines, plan), 1):
                first = semitones((ordinal(start), 0))
                wanted = [spelled(first + step * i, step) for i in range(24 + whole)]
                if inst == "02-viola" and (name.startswith("003") or
                                          name.startswith("002") or k in (1, 2, 4)):
                    # Olson pp. 67, 69 and 85 use B-flat ascending and
                    # C-flat descending except on three one-position lines.
                    for i, (o, alt) in enumerate(wanted):
                        if step > 0 and o % 7 == 5 and alt == 1:
                            wanted[i] = (o + 1, -1)
                        elif step < 0 and o % 7 == 6 and alt == 0:
                            wanted[i] = (o + 1, -1)
                if notes != wanted:
                    bad = next((i for i, (a, b) in enumerate(zip(notes, wanted)) if a != b), min(len(notes), len(wanted)))
                    errors.append(f"{inst} Ch 12 {name} line {k}: note {bad + 1} breaks the chromatic "
                                  f"line from {start} ({'ascending' if step > 0 else 'descending'}); "
                                  f"{len(notes)} notes, expected {len(wanted)}")
        if inst in RANGE:
            low, high = (semitones((ordinal(n), 0)) for n in RANGE[inst])
            four = [n for line in systems(BOOK / "ly" / inst / FOLDER / "003-four-octave-scale.ly") for n in line]
            span = [semitones(n) for n in four]
            if span and (min(span) != low or max(span) != high):
                errors.append(f"{inst} Ch 12 four-octave scale: range differs from {RANGE[inst][0]}-{RANGE[inst][1]}")
    return errors
