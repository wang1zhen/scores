"""Chapter 10 (violin, viola): broken thirds.

Every line is a chain of pairs a diatonic third apart whose first notes move
by scale steps. One position and one string (C major, F major for viola on one string, four bars of
twelve): pairs on degrees 0-11 rising, then 14-3 falling. Violin entire
scales: 0-23 rising, 26-3 falling. Viola Section II (24 keys): three-octave
keys rise 0-19 and fall 21-2; two-octave keys rise 0-14, turn on 16-14,
fall 15-2, then add the leading-tone pair and the tied tonic. Melodic minor
rises melodic and falls natural; spelling follows the key.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, semitones, systems  # noqa: E402

FOLDER = "10-broken-thirds"
STEPS = {"major": [0, 2, 4, 5, 7, 9, 11], "melodic": [0, 2, 3, 5, 7, 9, 11], "natural": [0, 2, 3, 5, 7, 8, 10]}
ALT = {"": 0, "is": 1, "es": -1}
# slug -> (tonic, mode, octaves), in the order of the source (p12-19)
VIOLA_KEYS = [
    ("c-major", "c3", "major", 3), ("a-melodic-minor", "a3", "minor", 2), ("f-major", "f3", "major", 3),
    ("d-melodic-minor", "d3", "minor", 3), ("b-flat-major", "bes3", "major", 2),
    ("g-melodic-minor", "g3", "minor", 3), ("e-flat-major", "ees3", "major", 3),
    ("c-melodic-minor", "c3", "minor", 3), ("a-flat-major", "aes3", "major", 2),
    ("f-melodic-minor", "f3", "minor", 3), ("d-flat-major", "des3", "major", 3),
    ("b-flat-melodic-minor", "bes3", "minor", 2), ("g-flat-major", "ges3", "major", 3),
    ("e-flat-melodic-minor", "ees3", "minor", 3), ("b-major", "b3", "major", 2),
    ("g-sharp-melodic-minor", "gis3", "minor", 3), ("e-major", "e3", "major", 3),
    ("c-sharp-melodic-minor", "cis3", "minor", 3), ("a-major", "a3", "major", 2),
    ("f-sharp-melodic-minor", "fis3", "minor", 3), ("d-major", "d3", "major", 3),
    ("b-melodic-minor", "b3", "minor", 2), ("g-major", "g3", "major", 3), ("e-melodic-minor", "e3", "minor", 3),
]


def tonic(name):
    return ordinal(name[0] + name[-1]), ALT[name[1:-1]]


def degree(t, d, form):
    o = t[0] + d
    return o, semitones(t) + 12 * (d // 7) + STEPS[form][d % 7] - semitones((o, 0))


def chain(t, rise, fall, up="major", down="major"):
    """Pairs (d, d+2) for d in rise, then (d, d-2) for d in fall."""
    notes = []
    for d in rise:
        notes += [degree(t, d, up), degree(t, d + 2, up)]
    for d in fall:
        notes += [degree(t, d, down), degree(t, d - 2, down)]
    return notes


def shape(notes, label):
    """Independent of key: pairs a third apart, first notes moving by step."""
    errs = []
    if len(notes) % 2:
        return [f"{label}: odd number of notes"]
    firsts = [notes[i][0] for i in range(0, len(notes), 2)]
    for i in range(0, len(notes), 2):
        if abs(notes[i + 1][0] - notes[i][0]) != 2 and notes[i + 1][0] != notes[i][0]:
            errs.append(f"{label}: pair at note {i + 1} is not a third")
            break
    turns = [b - a for a, b in zip(firsts, firsts[1:]) if abs(b - a) != 1]
    if len(turns) > 3 or any(abs(t) > 3 for t in turns):
        errs.append(f"{label}: pairs do not move by scale steps")
    return errs


def compare(got, want, label):
    if got == want:
        return []
    bad = next((i for i, (g, w) in enumerate(zip(got, want)) if g != w), min(len(got), len(want)))
    return [f"{label}: note {bad + 1} differs from the broken-third pattern ({len(got)} notes, expected {len(want)})"]


def check() -> list[str]:
    errors = []
    def c_major(s, rise, fall):  # C-major collection (no key signature) from s
        notes = chain((ordinal(s), 0), rise, fall)
        return [(o, 0) for o, _ in notes]
    one = (range(0, 12), range(14, 2, -1))
    plans = {
        ("01-violin", "002-one-position.ly"): ["a3", "c4", "e4", "g4"],
        ("02-viola", "002-one-position.ly"): ["d3", "f3", "a3", "c4"],
        ("01-violin", "003-one-string.ly"): ["a3", "e4", "b4", "f5"],
        ("02-viola", "003-one-string.ly"): ["d3", "a3", "e4", "b4"],
    }
    for (inst, name), starts in plans.items():
        path = BOOK / "ly" / inst / FOLDER / name
        lines = systems(path)
        if len(lines) != len(starts):
            errors.append(f"{inst} Ch 10 {name}: expected {len(starts)} lines, found {len(lines)}")
            continue
        for k, (got, s) in enumerate(zip(lines, starts), 1):
            errors += shape(got, f"{inst} Ch 10 {name} line {k}")
            expected = c_major(s, *one)
            one_flat = inst == "02-viola" and name == "003-one-string.ly"
            if one_flat:  # All four staves in the viola printing, p86.
                expected = [(o, -1 if o % 7 == 6 else 0) for o, _ in expected]
            errors += compare(got, expected, f"{inst} Ch 10 {name} line {k}")
        key = "f" if one_flat else "c"
        if re.findall(r"\\key (\w+) \\major", path.read_text()) != [key] * len(starts):
            errors.append(f"{inst} Ch 10 {name}: expected {key.upper()} major")
    for n, s in ((4, "a3"), (5, "g3")):
        name = f"00{n}-entire-scale-{n - 3}.ly"
        got = [x for line in systems(BOOK / "ly/01-violin" / FOLDER / name) for x in line]
        errors += shape(got, f"01-violin Ch 10 {name}")
        errors += compare(got, c_major(s, range(0, 24), range(26, 2, -1)), f"01-violin Ch 10 {name}")
    folder = BOOK / "ly/02-viola" / FOLDER
    for n, (slug, t, mode, octs) in enumerate(VIOLA_KEYS, 5):
        path = folder / f"{n:03d}-{slug}.ly"
        if not path.exists():
            errors.append(f"02-viola Ch 10: missing {path.name}")
            continue
        lines = systems(path)
        got = [x for line in lines for x in line]
        tt = tonic(t)
        up, down = ("major", "major") if mode == "major" else ("melodic", "natural")
        if octs == 3:
            want = chain(tt, range(0, 20), range(21, 1, -1), up, down)
            rows = 3
        else:
            want = chain(tt, range(0, 15), [], up, down) + chain(tt, [], [16], up, down)
            want += chain(tt, [], range(15, 1, -1), up, down)
            want += [degree(tt, 1, down), degree(tt, -1, up), degree(tt, 0, up), degree(tt, 0, up)]
            rows = 2
        label = f"02-viola Ch 10 {path.name}"
        if len(lines) != rows:
            errors.append(f"{label}: expected {rows} lines, found {len(lines)}")
        errors += shape(got, label)
        errors += compare(got, want, label)
        key = re.findall(r"\\key (\w+) \\(major|minor)", path.read_text())
        if set(key) != {(t[:-1], mode)}:
            errors.append(f"{label}: key signature differs from {t[:-1]} {mode}")
    return errors
