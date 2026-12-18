"""Chapter 11 (all instruments): broken fourths, fifths and sixths.

Every line is a chain of pairs a diatonic fourth, fifth or sixth apart
(C-major collection, no accidentals). The rising half has n pairs (lower note
first) whose lower notes climb by step from the first note; the falling half
has n pairs (upper note first) whose upper notes fall by step and end one step
above the first note. Fourths have bars of twelve (n = 12), fifths and sixths
bars of eight (n = 8). The falling half starts either one step above the last
upper note ("top") or, in the violin and viola fourths on one string, with
one pair below it before the turn ("turn"). The checks also compare the
starting note of every line with the source.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, systems  # noqa: E402

FOLDER = "11-broken-fourths-fifths-sixths"


def expected(start: str, n: int, k: int, desc: str) -> list[tuple[int, int]]:
    s = ordinal(start)
    notes = []
    for i in range(n):
        notes += [s + i, s + i + k]
    top = s + n + k
    if desc == "top":
        for j in range(n):
            notes += [top - j, top - j - k]
    else:
        notes += [top - 2, top - 2 - k]
        for j in range(n - 1):
            notes += [top - 1 - j, top - 1 - j - k]
    return [(o, 0) for o in notes]


def shape(notes, n, k, label):
    """Rule check independent of the expected start: intervals and steps."""
    errs = []
    if len(notes) != 4 * n:
        return [f"{label}: {len(notes)} notes, expected {4 * n}"]
    if any(alt for _, alt in notes):
        errs.append(f"{label}: accidental in a C-major line")
    ps = [notes[i:i + 2] for i in range(0, len(notes), 2)]
    for i, (a, b) in enumerate(ps):
        rising = i < n
        lo, hi = (a, b) if rising else (b, a)
        if hi[0] - lo[0] != k:
            errs.append(f"{label}: pair {i + 1} is not a {k + 1}th")
    lows = [p[0][0] for p in ps[:n]]
    if any(b - a != 1 for a, b in zip(lows, lows[1:])):
        errs.append(f"{label}: rising pairs do not move by step")
    tops = [p[0][0] for p in ps[n:]]
    tail = tops[1:] if tops[0] == tops[2] else tops
    if any(a - b != 1 for a, b in zip(tail, tail[1:])):
        errs.append(f"{label}: falling pairs do not move by step")
    if tops[-1] - k != lows[0] + 1:
        errs.append(f"{label}: does not end one step above the first note")
    return errs


def down5(name: str) -> str:
    o = ordinal(name) - 4
    return "cdefgab"[o % 7] + str(o // 7)


VN = {
    "002-fourths-one-position.ly": (12, 3, "top", ["a3", "c4", "e4", "g4"]),
    "003-fourths-one-string.ly": (12, 3, "turn", ["a3", "e4", "b4", "f5"]),
    "007-fifths-one-string.ly": (8, 4, "top", ["a3", "e4", "b4", "f5"]),
    "009-sixths-one-string.ly": (8, 5, "top", ["a3", "e4", "b4", "f5"]),
}
VA = {name: (n, k, d, [down5(s) for s in st]) for name, (n, k, d, st) in VN.items()}
VC = {
    "002-fourths-one-position.ly": (12, 3, "top", ["d2", "f2", "a2", "c3"]),
    "003-fourths-one-string.ly": (12, 3, "top", ["d2", "a2", "e3", "b3"]),
    "006-fifths-one-string.ly": (8, 4, "top", ["d2", "a2", "e3", "b3"]),
    "008-sixths-one-string.ly": (8, 5, "top", ["d2", "a2", "e3", "b3"]),
}


def check() -> list[str]:
    errors = []
    for inst, plan in (("01-violin", VN), ("02-viola", VA), ("03-cello", VC)):
        for name, (n, k, desc, starts) in plan.items():
            path = BOOK / "ly" / inst / FOLDER / name
            if not path.exists():
                errors.append(f"{inst} Ch 11: missing {name}")
                continue
            lines = systems(path)
            if len(lines) != len(starts):
                errors.append(f"{inst} Ch 11 {name}: expected {len(starts)} lines, found {len(lines)}")
            for i, (notes, start) in enumerate(zip(lines, starts)):
                label = f"{inst} Ch 11 {name} line {i + 1}"
                errs = shape(notes, n, k, label)
                if not errs and notes != expected(start, n, k, desc):
                    errs.append(f"{label}: does not start on {start} with the '{desc}' turn")
                errors += errs
            text = path.read_text()
            if inst == "03-cello" and name != "002-fourths-one-position.ly":
                if text.count(r"\etcMark") != 8:
                    errors.append(f"{inst} Ch 11 {name}: expected two 'etc.' per line")
    return errors


if __name__ == "__main__":
    errs = check()
    print("\n".join(errs) or "ch11 ok")
