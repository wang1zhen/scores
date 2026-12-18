"""Chapter 1: every line rises 16 notes, turns, and descends to one step above the start."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, systems  # noqa: E402

ONE_POSITION = list(range(16)) + [14, 15] + list(range(14, 0, -1))


def check() -> list[str]:
    errors = []
    folder = "01-scales-in-one-position"
    plan = {"01-violin": (["001-positions.ly"], "a3", 7),
            "02-viola": (["001-positions.ly"], "d3", 7),
            "03-cello": (["001-lower-positions.ly", "002-higher-positions.ly"], "d2", 14)}
    for inst, (files, start, count) in plan.items():
        lines = [line for name in files for line in systems(BOOK / "ly" / inst / folder / name)]
        if len(lines) != count:
            errors.append(f"{inst} Ch 1: expected {count} lines, found {len(lines)}")
        for k, notes in enumerate(lines):
            wanted = [(ordinal(start) + k + d, 0) for d in ONE_POSITION]
            if notes != wanted:
                errors.append(f"{inst} Ch 1 line {k + 1}: pitches differ from the one-position pattern")
    return errors
