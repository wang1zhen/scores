"""Chapter 12 (cello): the chromatic scale.

One position (source p76-79): fourteen exercises, each two lines of 24 notes.
The first line rises by half-steps from the starting note, spelled with sharps;
the second falls from two octaves higher to a half-step above the start, spelled
with flats except for five final sharps on pp. 77–79.  The last exercise closes with a whole note on the starting note.

Four octaves (source p55-60): one file per starting note.  The scale rises 12 x N
half-steps from the tonic (sharps; the tonic keeps the spelling of the label,
so E-flat and B-flat rise Eb E F F# ... and Bb B C C# ...), then falls the same
number of half-steps from the tonic N octaves higher, spelled with flats, ending
a half-step above the tonic as printed.  Each line has 24 notes; B closes with
a whole-note tonic.  Bb and B span three octaves, the others four.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, LETTERS, semitones, systems  # noqa: E402

FOLDER = BOOK / "ly" / "03-cello" / "12-chromatic-scale"
SHARP = [(0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (3, 0), (3, 1), (4, 0), (4, 1), (5, 0), (5, 1), (6, 0)]
FLAT = [(0, 0), (1, -1), (1, 0), (2, -1), (2, 0), (3, 0), (4, -1), (4, 0), (5, -1), (5, 0), (6, -1), (6, 0)]

ONE = ["cis2", "dis2", "f2", "g2", "a2", "b2", "c3", "cis3", "dis3", "f3", "g3", "a3", "b3", "c4"]
# file stem, tonic, octaves, whole note at the end
FOUR = [("c", "c2", 4, 0), ("c-sharp", "cis2", 4, 0), ("d", "d2", 4, 0), ("e-flat", "ees2", 4, 0),
        ("e", "e2", 4, 0), ("f", "f2", 4, 0), ("f-sharp", "fis2", 4, 0), ("g", "g2", 4, 0),
        ("g-sharp", "gis2", 4, 0), ("a", "a2", 4, 0), ("b-flat", "bes2", 3, 0), ("b", "b2", 3, 1)]


def parse(name: str) -> tuple[int, int]:
    """'cis2' -> (ordinal, alteration) as in exercises.systems()."""
    alt = name.count("is") - name.count("es")
    return int(name[-1]) * 7 + LETTERS.index(name[0]), alt


def spelled(semi: int, up: bool, tonic: tuple[int, int] | None = None) -> tuple[int, int]:
    if tonic is not None and up and semi % 12 == semitones(tonic) % 12:
        return (semi // 12 * 7 + tonic[0] % 7, tonic[1])
    deg, alt = (SHARP if up else FLAT)[semi % 12]
    return (semi // 12 * 7 + deg, alt)


def compare(errors, label, lines, wanted, sizes):
    if [len(line) for line in lines] != sizes:
        errors.append(f"cello Ch 12 {label}: notes per line {[len(x) for x in lines]}, expected {sizes}")
    notes = [n for line in lines for n in line]
    if notes != wanted:
        bad = next((i for i, (a, b) in enumerate(zip(notes, wanted)) if a != b), min(len(notes), len(wanted)))
        errors.append(f"cello Ch 12 {label}: note {bad + 1} breaks the chromatic line "
                      f"(rising with sharps, falling with flats); {len(notes)} notes, expected {len(wanted)}")


def check() -> list[str]:
    errors = []
    files = sorted(FOLDER.glob("*.ly"))
    one = [p for p in files if "-one-position-" in p.name and "patterns" not in p.name]
    four = [p for p in files if "-four-octaves-" in p.name and "patterns" not in p.name]
    if len(one) != len(ONE):
        errors.append(f"cello Ch 12: {len(one)} one-position files, expected {len(ONE)}")
    for k, (path, start) in enumerate(zip(one, ONE), 1):
        s = semitones(parse(start))
        last = k == len(ONE)
        wanted = [spelled(s + i, True) for i in range(24)] + [spelled(s + 24 - i, False) for i in range(24)]
        if k in (4, 5, 10, 11, 12):
            wanted[-1] = spelled(s + 1, True)
        if last:
            wanted.append(spelled(s, False))
        compare(errors, f"{path.name} (from {start})", systems(path), wanted, [24, 24 + last])
        span = [semitones(n) for line in systems(path) for n in line]
        if span and (min(span) != s or max(span) != s + 24):
            errors.append(f"cello Ch 12 {path.name}: range differs from two octaves above {start}")
    if len(four) != len(FOUR):
        errors.append(f"cello Ch 12: {len(four)} four-octave files, expected {len(FOUR)}")
    for path, (stem, tonic, octaves, whole) in zip(four, FOUR):
        if not path.name.endswith(f"-four-octaves-{stem}.ly"):
            errors.append(f"cello Ch 12: {path.name} out of order, expected {stem}")
            continue
        t = parse(tonic)
        s, n = semitones(t), 12 * octaves
        wanted = [spelled(s + i, True, t) for i in range(n)] + [spelled(s + n - i, False) for i in range(n)]
        if whole:
            wanted.append(spelled(s, True, t))
        nlines = 2 * n // 24
        compare(errors, path.name, systems(path), wanted, [24] * (nlines - 1) + [24 + whole])
        span = [semitones(x) for line in systems(path) for x in line]
        if span and (min(span) != s or max(span) != s + n):
            errors.append(f"cello Ch 12 {path.name}: range differs from {tonic} plus {octaves} octaves")
    return errors
