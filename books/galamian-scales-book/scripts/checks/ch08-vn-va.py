"""Chapter 8 (violin, viola): four-octave arpeggios.

Every line takes a chord cell from its lowest note, repeats it through four
octaves to the top note (start + four octaves) and returns by the same notes.
Triad lines have 24 notes (3-note cell, groups of twelve), seventh lines 32
(4-note cell, groups of eight).  The viola's diminished triads carry the
optional parenthesised seventh, so they have 32 notes.  Each part ends on a
whole-note tonic.  The chord of each line is given here by its spelled lowest
note, letter steps and semitones, so a wrong pitch, spelling or octave fails.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, semitones, systems  # noqa: E402

FOLDER = "08-four-octave-arpeggios"
# kind: (letter steps, semitones) of the cell above its lowest note
KINDS = {
    "minor": ((0, 2, 4), (0, 3, 7)),
    "major": ((0, 2, 4), (0, 4, 7)),
    "aug": ((0, 2, 4), (0, 4, 8)),
    "six-four": ((0, 3, 5), (0, 5, 9)),        # subdominant six-four: 5th, root, 3rd of IV
    "dim": ((0, 2, 4), (0, 3, 6)),             # leading-tone triad of the next key
    "dim+7": ((0, 2, 4, 5), (0, 3, 6, 9)),     # viola: with the parenthesised seventh, spelled as a sixth
    "add2": ((0, 1, 2, 4), (0, 2, 4, 7)),
    "dom7": ((0, 2, 4, 6), (0, 4, 7, 10)),
    "inv": ((0, 2, 4, 5), (0, 3, 6, 8)),       # dominant seventh, first inversion
    "dim7": ((0, 2, 4, 6), (0, 3, 6, 9)),
    "dim7-0235": ((0, 2, 3, 5), (0, 3, 6, 9)),  # spellings as printed in the source
    "dim7-0135": ((0, 1, 3, 5), (0, 3, 6, 9)),
}

# Violin lines: (lowest note, alteration, kind); the viola is a fifth lower.
VN_TRIADS = [
    [("g3", 0, "minor"), ("g3", 0, "major"), ("g3", 0, "aug"), ("g3", 0, "six-four"),
     ("g3", 0, "dim"), ("a3", -1, "minor"), ("a3", -1, "major")],
    [("a3", -1, "aug"), ("a3", -1, "six-four"), ("g3", 1, "dim"), ("a3", 0, "minor"), ("a3", 0, "major"),
     ("a3", 0, "aug"), ("a3", 0, "six-four"), ("a3", 0, "dim"), ("b3", -1, "minor")],
    [("b3", -1, "major"), ("b3", -1, "aug"), ("b3", -1, "six-four"), ("a3", 1, "dim"), ("b3", 0, "major")],
]
VN_SEVENTHS = [
    [("g3", 0, "add2"), ("g3", 0, "dom7")],
    [("g3", 0, "dim7-0235"), ("g3", 0, "inv"), ("a3", -1, "add2"), ("a3", -1, "dom7"), ("g3", 1, "dim7"),
     ("g3", 1, "inv"), ("a3", 0, "add2"), ("a3", 0, "dom7"), ("a3", 0, "dim7-0235")],
    [("a3", 0, "inv"), ("b3", -1, "add2"), ("b3", -1, "dom7"), ("b3", -1, "dim7-0135"),
     ("a3", 1, "inv"), ("b3", 0, "add2")],
]
FILES = {"triads": ["002-triads-1.ly", "003-triads-2.ly", "004-triads-3.ly"],
         "sevenths": ["006-sevenths-1.ly", "007-sevenths-2.ly", "008-sevenths-3.ly"]}
# Source lines per page (one snippet per page); the viola moves one seventh line to its last page.
PAGES = {"01-violin": {"triads": [7, 9, 5], "sevenths": [2, 9, 6]},
         "02-viola": {"triads": [7, 9, 5], "sevenths": [2, 8, 7]}}
LOWEST = {"01-violin": ordinal("g3"), "02-viola": ordinal("c3")}


def down_a_fifth(note):
    o, alt = note
    target = (o - 4, 0)
    return (o - 4, semitones(note) - 7 - semitones(target))


def plan(inst):
    """Per file: list of ((lowest note), kind)."""
    out = {}
    for block, pages in (("triads", VN_TRIADS), ("sevenths", VN_SEVENTHS)):
        flat = [line for page in pages for line in page]
        for name, count in zip(FILES[block], PAGES[inst][block]):
            lines = []
            page, flat = flat[:count], flat[count:]
            for letter, alt, kind in page:
                note = (ordinal(letter), alt)
                if inst == "02-viola":
                    note = down_a_fifth(note)
                    kind = "dim+7" if kind == "dim" else kind
                    # The viola spells this one E-flat G-flat A C (p66 line 5).
                    kind = "dim7-0235" if kind == "dim7-0135" else kind
                lines.append((note, kind))
            out[name] = lines
    return out


def expected(start, kind):
    steps, semis = KINDS[kind]
    o0 = start[0]
    cell = []
    for st, se in zip(steps, semis):
        o = o0 + st
        cell.append((o, semitones(start) + se - semitones((o, 0))))
    up = [(o + 7 * k, alt) for k in range(4) for o, alt in cell]
    return up + [(o0 + 28, start[1])] + up[:0:-1]


def check() -> list[str]:
    errors = []
    for inst in ("01-violin", "02-viola"):
        folder = BOOK / "ly" / inst / FOLDER
        files = plan(inst)
        names = list(files)
        found = sorted(p.name for p in folder.glob("[0-9][0-9][0-9]-*.ly") if "primary-patterns" not in p.name)
        if found != sorted(names):
            errors.append(f"{inst} Ch 8: snippet files differ from the expected list")
            continue
        total = 0
        for name in names:
            lines = systems(folder / name)
            want_lines = files[name]
            total += len(lines)
            if len(lines) != len(want_lines):
                errors.append(f"{inst} Ch 8 {name}: expected {len(want_lines)} lines, found {len(lines)}")
                continue
            for n, (got, (start, kind)) in enumerate(zip(lines, want_lines), 1):
                want = expected(start, kind)
                if name in (FILES["triads"][-1], FILES["sevenths"][-1]) and n == len(lines):
                    want = want + [start]  # each block ends on a whole-note tonic
                if got != want:
                    bad = next((i for i, (g, w) in enumerate(zip(got, want)) if g != w), min(len(got), len(want)))
                    errors.append(f"{inst} Ch 8 {name} line {n}: note {bad + 1} is not the four-octave {kind} "
                                  f"arpeggio ({len(got)} notes, expected {len(want)})")
                low, high = min(p[0] for p in got), max(p[0] for p in got)
                if low < LOWEST[inst] or high - low != 28:
                    errors.append(f"{inst} Ch 8 {name} line {n}: range is not four octaves above the open string")
        if total != 38:
            errors.append(f"{inst} Ch 8: expected 21 triad and 17 seventh lines, found {total}")
    return errors


if __name__ == "__main__":
    problems = check()
    print("\n".join(problems) or "Chapter 8 (violin, viola): all arpeggios agree.")
