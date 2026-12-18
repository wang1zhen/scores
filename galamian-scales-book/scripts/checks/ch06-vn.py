"""Chapter 6 (violin): arpeggios in one position.

Groups of twelve: two-octave arpeggios of three chord tones, up seven notes and
down five. The bars follow the lowest note G, A-flat, ... F-sharp and G an
octave higher. Each group opens with the diminished triad a half-step below
(not for the first G), then minor, flat submediant six, augmented, relative
minor six, dominant seventh (no fifth), subdominant six-four, minor
subdominant six-four, suspended fourth and major. A C major chord ends.
Groups of sixteen: four chord tones, up nine notes and down seven: the
dominant seventh of the next key in first inversion (from the half-step
below), added second, dominant seventh and diminished seventh. The final bar
is the corrected F-sharp major seventh, then the whole-note tonic F-sharp.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, semitones, systems  # noqa: E402

FOLDER = BOOK / "ly" / "01-violin" / "06-arpeggios-in-one-position"
TWELVE = [(f"{n:03d}-twelve-{n - 1}.ly", lines) for n, lines in zip(range(2, 10), [7, 9, 9, 9, 9, 9, 9, 3])]
SIXTEEN = [("011-sixteen-1.ly", 4), ("012-sixteen-2.ly", 10), ("013-sixteen-3.ly", 10)]

# Group roots (lowest notes) with their key signatures and leading tones.
ROOTS = ["g3", "a3-", "a3", "b3-", "b3", "c4", "c4+", "d4", "e4-", "e4", "f4", "f4+", "g4"]
KEYS = ["g", "aes", "a", "bes", "b", "c", "cis", "d", "ees", "e", "f", "fis", "g"]
LEADING = {"aes": "g3", "a": "g3+", "bes": "a3", "b": "a3+", "c": "b3", "cis": "b3+", "d": "c4+",
           "des": "c4", "ees": "d4", "e": "d4+", "f": "e4", "fis": "e4+", "g": "f4+"}

# Shape: (letter steps, semitones) of the chord tones above the root.
THREE = {
    "diminished": ((2, 4), (3, 6)), "minor": ((2, 4), (3, 7)), "flat six": ((2, 5), (3, 8)),
    "augmented": ((2, 5), (4, 8)), "relative minor six": ((2, 5), (4, 9)),
    "dominant seventh": ((2, 6), (4, 10)), "subdominant six-four": ((3, 5), (5, 9)),
    "minor subdominant six-four": ((3, 5), (5, 8)), "suspended fourth": ((3, 4), (5, 7)),
    "major": ((2, 4), (4, 7)),
}
CYCLE = list(THREE)
FOUR = {
    "dominant seventh, first inversion": ((2, 4, 5), (3, 6, 8)), "added second": ((1, 2, 4), (2, 4, 7)),
    "dominant seventh": ((2, 4, 6), (4, 7, 10)), "diminished seventh": (None, (3, 6, 9)),
    "major seventh": ((2, 4, 6), (4, 7, 11)),
}


def note(name):
    alt = name.count("+") - name.count("-")
    return ordinal(name.rstrip("+-")), alt


def key_of(o_alt, key):
    """The key's alteration of a letter (major keys only)."""
    sharps, flats = "fcgdaeb", "beadgcf"
    count = {"c": 0, "g": 1, "d": 2, "a": 3, "e": 4, "b": 5, "fis": 6, "cis": 7,
             "f": -1, "bes": -2, "ees": -3, "aes": -4, "des": -5}[key]
    letter = "cdefgab"[o_alt[0] % 7]
    if count > 0:
        return 1 if letter in sharps[:count] else 0
    return -1 if letter in flats[:-count] else 0


def expected_bars():
    """(part, root, shape) for every bar in order."""
    bars = [("A", note("g3"), shape, "c") for shape in CYCLE[1:]]
    for root, key in zip(ROOTS[1:], KEYS[1:]):
        bars.append(("A", note(LEADING[key]), "diminished", key))
        bars += [("A", note(root), shape, key) for shape in CYCLE[1:]]
    sixteen = [("B", note("g3"), s, "g") for s in ("added second", "dominant seventh", "diminished seventh")]
    # The sixteen-note groups use D-flat instead of C-sharp.
    for root, key in zip(ROOTS[1:6] + ["d4-"] + ROOTS[7:12], KEYS[1:6] + ["des"] + KEYS[7:12]):
        sixteen.append(("B", note(LEADING[key]), "dominant seventh, first inversion", key))
        sixteen += [("B", note(root), s, key) for s in ("added second", "dominant seventh", "diminished seventh")]
    sixteen.append(("B", note("f4+"), "major seventh", "fis"))
    return bars, sixteen


def octave(n, k):
    return n[0] + 7 * k, n[1]


def check_bar(where, notes, root, shape, key):
    errors = []
    size = len(notes)
    tones = notes[:3] if size == 12 else notes[:4]
    if size == 12:
        a, b, c = tones
        pattern = [a, b, c, octave(a, 1), octave(b, 1), octave(c, 1), octave(a, 2), octave(c, 1), octave(b, 1), octave(a, 1), c, b]
        letters, steps = THREE[shape]
    else:
        a, b, c, d = tones
        pattern = [a, b, c, d] + [octave(x, 1) for x in tones] + [octave(a, 2)] + [octave(x, 1) for x in (d, c, b, a)] + [d, c, b]
        letters, steps = FOUR[shape]
    if notes != pattern:
        errors.append(f"{where}: notes do not follow the arpeggio pattern")
    if tones[0] != root:
        errors.append(f"{where}: lowest note {tones[0]}, expected {root}")
    base = semitones(tones[0])
    if tuple(semitones(t) - base for t in tones[1:]) != steps:
        errors.append(f"{where}: not a {shape}")
    if letters and tuple(t[0] - tones[0][0] for t in tones[1:]) != letters:
        errors.append(f"{where}: {shape} spelled with the wrong letters")
    if shape not in ("diminished", "dominant seventh, first inversion") and root[1] != key_of(root, key):
        errors.append(f"{where}: root not spelled in the key of {key}")
    return errors


def keys_per_line(path):
    text = path.read_text().split(r"\absolute", 1)[1]
    return [re.search(r"\\key (\w+) \\major", chunk).group(1) for chunk in text.split(r"\break")]


def check() -> list[str]:
    errors = []
    a_bars, b_bars = expected_bars()
    notes_a, notes_b, keys = [], [], []
    for name, count in TWELVE:
        lines = systems(FOLDER / name)
        if len(lines) != count:
            errors.append(f"violin Ch 6 {name}: {len(lines)} lines, expected {count}")
        for k, line in enumerate(lines):
            if name.startswith("009") and k == len(lines) - 1:
                if line[-4:] != [note("c4"), note("g4"), note("e5"), note("c6")]:
                    errors.append("violin Ch 6: the final C major chord is wrong")
                line = line[:-4]
            want = 36 if (name.startswith("002") and k == 0) else 24
            if len(line) != want:
                errors.append(f"violin Ch 6 {name} line {k + 1}: {len(line)} notes, expected {want}")
            notes_a += line
        keys += [(name, k) for k in keys_per_line(FOLDER / name)]
    for name, count in SIXTEEN:
        lines = systems(FOLDER / name)
        if len(lines) != count:
            errors.append(f"violin Ch 6 {name}: {len(lines)} lines, expected {count}")
        for k, line in enumerate(lines):
            if name.startswith("013") and k == len(lines) - 1:
                if line[-1] != note("f4+"):
                    errors.append("violin Ch 6: the final whole note is not the tonic F-sharp")
                line = line[:-1]
            if len(line) != 32:
                errors.append(f"violin Ch 6 {name} line {k + 1}: {len(line)} notes, expected 32")
            notes_b += line
    if len(notes_a) != 12 * len(a_bars) or len(notes_b) != 16 * len(b_bars):
        return errors + ["violin Ch 6: wrong number of bars"]
    for i, (_, root, shape, key) in enumerate(a_bars):
        errors += check_bar(f"violin Ch 6 twelve, bar {i + 1} ({shape})", notes_a[12 * i:12 * i + 12], root, shape, key)
    for i, (_, root, shape, key) in enumerate(b_bars):
        errors += check_bar(f"violin Ch 6 sixteen, bar {i + 1} ({shape})", notes_b[16 * i:16 * i + 16], root, shape, key)
    # Key signature of each line: the key of its first bar (three bars on the first line).
    for k, (name, key) in enumerate(keys):
        want = a_bars[0 if k == 0 else 1 + 2 * k][3]
        if key != want:
            errors.append(f"violin Ch 6 {name}: line in {key}, expected {want}")
    return errors


if __name__ == "__main__":
    print("\n".join(check()) or "ok")
