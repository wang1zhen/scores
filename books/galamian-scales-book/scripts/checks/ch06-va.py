"""Chapter 6 (viola): arpeggios in one position.

Part A (groups of twelve notes): for each root a cycle of ten three-note
chords, each played over two octaves (seven notes up, five down). The first
group (C) has no leading-tone diminished triad. Part A ends with an F major
chord. Part B (groups of sixteen notes): four-note chords over two octaves
(nine up, seven down); the C group lacks the dominant seventh on the leading
tone, the B group adds a major seventh and ends on a whole-note B.

Every bar is rebuilt from its root and chord shape (letter steps and
semitones above the root, so the spelling is checked too), and the key of
every line and every key change is compared with the group's key.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, semitones, systems  # noqa: E402

FOLDER = BOOK / "ly" / "02-viola" / "06-arpeggios-in-one-position"
# (letter steps, semitones) above the group root.
SHAPES = {
    "dim": [(-1, -1), (1, 2), (3, 5)], "min": [(0, 0), (2, 3), (4, 7)],
    "M6": [(0, 0), (2, 3), (5, 8)], "aug": [(0, 0), (2, 4), (5, 8)],
    "m6": [(0, 0), (2, 4), (5, 9)], "d7": [(0, 0), (2, 4), (6, 10)],
    "M64": [(0, 0), (3, 5), (5, 9)], "m64": [(0, 0), (3, 5), (5, 8)],
    "sus": [(0, 0), (3, 5), (4, 7)], "maj": [(0, 0), (2, 4), (4, 7)],
    "V7": [(-1, -1), (1, 2), (3, 5), (4, 7)], "add2": [(0, 0), (1, 2), (2, 4), (4, 7)],
    "dom7": [(0, 0), (2, 4), (4, 7), (6, 10)], "dim7": [(0, 0), (2, 3), (3, 6), (5, 9)],
    "dim7b": [(0, 0), (1, 3), (3, 6), (5, 9)], "maj7": [(0, 0), (2, 4), (4, 7), (6, 11)],
}
CYCLE_A = ["dim", "min", "M6", "aug", "m6", "d7", "M64", "m64", "sus", "maj"]
# Part A: (root, key, lines of the group as bar counts)
PART_A = [("c3", "f", [3, 2, 2, 2])] + [
    (r, k, [2] * 5) for r, k in [("des3", "des"), ("d3", "d"), ("ees3", "ees"), ("e3", "e"),
                                 ("f3", "f"), ("fis3", "fis"), ("g3", "g"), ("aes3", "aes"),
                                 ("a3", "a"), ("bes3", "bes"), ("b3", "b"), ("c4", "c")]]
FILES_A = [("002-twelve-1", 7), ("003-twelve-2", 9), ("004-twelve-3", 9), ("005-twelve-4", 9),
           ("006-twelve-5", 9), ("007-twelve-6", 9), ("008-twelve-7", 9), ("009-twelve-8", 3)]
PART_B = ["c", "des", "d", "ees", "e", "f", "ges", "g", "aes", "a", "bes", "b"]
FILES_B = [("011-sixteen-1", 4), ("012-sixteen-2", 10), ("013-sixteen-3", 10)]


def pitch(name):
    """LilyPond pitch name such as ees3 or fis -> (ordinal, alteration)."""
    m = re.fullmatch(r"([a-g])((?:is|es)*)(\d?)", name)
    return ordinal(m[1] + (m[3] or "3")), m[2].count("is") - m[2].count("es")


def chord_tones(root, shape):
    o, _ = root
    return [(o + k, semitones(root) + s - semitones((o + k, 0))) for k, s in SHAPES[shape]]


def arpeggio(root, shape):
    t = chord_tones(root, shape)
    up = [(o + 7 * n, a) for n in range(3) for o, a in t][: 2 * len(t) + 1]
    return up + up[-2: -len(t) * 2 - 1: -1][: len(t) * 2 - 1]


def expected():
    """Lines of (bars, keys at line start and at each key change, extra notes)."""
    lines = []
    for root, key, counts in PART_A:
        shapes = CYCLE_A[1:] if root == "c3" else CYCLE_A
        for n in counts:
            lines.append(([(pitch(root), s) for s in shapes[:n]], [key], []))
            shapes = shapes[n:]
    lines[-1][2].extend(pitch(p) for p in ("f3", "c4", "a4", "f5"))  # closing F major chord
    bars = [("c", "add2"), ("c", "dom7"), ("c", "dim7")]
    for r in PART_B[1:]:
        bars += [(r, "V7"), (r, "add2"), (r, "dom7"), (r, "dim7b" if r == "des" else "dim7")]
    bars.append(("b", "maj7"))
    part_b, i = [], 0
    sizes = [2] + [2] * 22 + [3]  # bars per line; key changes after every dim7
    for size in sizes:
        group = bars[i: i + size]
        keys = [group[0][0]] + [b[0] for a, b in zip(group, group[1:]) if a[0] != b[0]]
        part_b.append(([(pitch(r), s) for r, s in group], keys, []))
        i += size
    part_b[-1][2].append(pitch("b3"))  # closing whole note
    return lines, part_b


def check() -> list[str]:
    errors = []
    part_a, part_b = expected()
    for files, want_lines in ((FILES_A, part_a), (FILES_B, part_b)):
        got_lines = []
        for name, count in files:
            path = FOLDER / f"{name}.ly"
            if not path.exists():
                errors.append(f"viola Ch 6: missing {path.name}")
                return errors
            notes = systems(path)
            keys = [re.findall(r"\\key\s+([a-g](?:is|es)*)\s+\\major", chunk)
                    for chunk in path.read_text().split(r"\absolute", 1)[1].split(r"\break")]
            if len(notes) != count:
                errors.append(f"viola Ch 6 {name}: expected {count} lines, found {len(notes)}")
            got_lines += [(name, k + 1, n, ks) for k, (n, ks) in enumerate(zip(notes, keys))]
        if len(got_lines) != len(want_lines):
            errors.append(f"viola Ch 6: expected {len(want_lines)} lines, found {len(got_lines)}")
        for (name, k, notes, keys), (bars, want_keys, extra) in zip(got_lines, want_lines):
            if keys != want_keys:
                errors.append(f"viola Ch 6 {name} line {k}: keys {keys}, expected {want_keys}")
            want = [p for root, shape in bars for p in arpeggio(root, shape)] + extra
            if notes != want:
                bad = next((i for i, (g, w) in enumerate(zip(notes, want)) if g != w), min(len(notes), len(want)))
                size = len(arpeggio(*bars[0]))
                errors.append(f"viola Ch 6 {name} line {k}: bar {bad // size + 1} note {bad % size + 1} "
                              f"differs from the {bars[min(bad // size, len(bars) - 1)][1]} arpeggio "
                              f"({len(notes)} notes, expected {len(want)})")
    return errors


if __name__ == "__main__":
    problems = check()
    print("\n".join(problems) or "ch06-va: all bars match")
    sys.exit(1 if problems else 0)
