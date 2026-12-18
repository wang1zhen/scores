"""Chapter 2: each line rises twelve diatonic steps on one string, then descends
twelve notes in one of three shapes (C major, no accidentals)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, systems  # noqa: E402

FOLDER = "02-scales-on-one-string"


def shape(start: str, kind: str) -> list[tuple[int, int]]:
    """Bar 2 starts a step above the top note (up), a step below it (down),
    or with the lower neighbour and the top note again (turn)."""
    s = ordinal(start)
    top = s + 11
    if kind == "up":
        down = [top + 1 - i for i in range(12)]
    elif kind == "down":
        down = [top - 1 - i for i in range(12)]
    else:
        down = [top - 1, top] + [top - 1 - i for i in range(10)]
    return [(n, 0) for n in list(range(s, s + 12)) + down]


VIOLIN = {
    "001-one-finger.ly": [("a3", "up"), ("b3", "up"), ("c4", "up"), ("d4", "down")],
    "002-two-finger.ly": [("a3", "up"), ("b3", "up"), ("c4", "up"), ("d4", "down")] * 2,
    "003-three-finger.ly": [("a3", "turn"), ("b3", "turn"), ("c4", "down"), ("b3", "down")],
    "004-four-finger.ly": [("a3", "up"), ("b3", "up"), ("c4", "up"), ("c4", "down")],
}
# The viola part is the violin part four diatonic steps lower (C string).
LOWER = {"a3": "d3", "b3": "e3", "c4": "f3", "d4": "g3"}
VIOLA = {name: [(LOWER[s], k) for s, k in lines] for name, lines in VIOLIN.items()}
CELLO = {
    "001-one-finger.ly": [("d2", "up"), ("e2", "up"), ("f2", "up"), ("g2", "up"), ("a2", "up")],
    "002-two-finger.ly": [("b3", "up"), ("c4", "up"), ("d4", "up"), ("e4", "down"),
                          ("b3", "up"), ("c4", "up"), ("d4", "up"), ("e4", "up")],
    "003-three-finger.ly": [("e3", "turn"), ("f3", "turn"), ("g3", "turn"), ("a3", "down")],
    "004-four-finger.ly": [("a2", "up"), ("b2", "up"), ("c3", "up"), ("c3", "down")],
}


def check() -> list[str]:
    errors = []
    for inst, plan in (("01-violin", VIOLIN), ("02-viola", VIOLA), ("03-cello", CELLO)):
        for name, wanted_lines in plan.items():
            path = BOOK / "ly" / inst / FOLDER / name
            if not path.exists():
                errors.append(f"{inst} Ch 2: missing {name}")
                continue
            lines = systems(path)
            if len(lines) != len(wanted_lines):
                errors.append(f"{inst} Ch 2 {name}: expected {len(wanted_lines)} lines, found {len(lines)}")
            for k, (notes, (start, kind)) in enumerate(zip(lines, wanted_lines)):
                if notes != shape(start, kind):
                    errors.append(f"{inst} Ch 2 {name} line {k + 1}: pitches differ from the {kind} pattern from {start}")
            text = path.read_text()
            # Every continuation line that starts must end (\fe) in the same row.
            starts = text.count(r"\fl ") + text.count(r"\fr")
            ends = text.count(r"\fe") + text.count(r"\fr")
            if starts != ends:
                errors.append(f"{inst} Ch 2 {name}: {starts} continuation lines start but {ends} end")
    return errors
