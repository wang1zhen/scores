"""Chapter 9 (cello): arpeggios on one string, written for the C string (source PDF p98-103).

Triads: 48 bars on 24 lines, roots C2 ... B2 in root position, each root as major, minor,
diminished, augmented (seven notes up over two octaves, five down), then a whole-note B2.
The source spells E and B augmented enharmonically (E-G#-C, B-D#-G); this is kept.
Diminished sevenths: 12 bars on 6 lines, chromatic starts C2 ... B2, nine notes up over two
octaves and seven down, spelled as printed; whole-note C3 at the end.
Dominant sevenths: 12 bars on 6 lines, first-inversion dominant sevenths on the bass C2 ... B2
(intervals above the bass: minor third, diminished fifth, minor sixth), same contour, whole-note C3.
Every bar is checked for its chord tones and spelling, every line for its labels, clef and
the number of upper fingerings.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, LETTERS, NATURAL, ordinal, systems  # noqa: E402

FOLDER = BOOK / "ly" / "03-cello" / "09-arpeggios-on-one-string"
TRIAD_FILES = [("002-triads-c-d.ly", 6), ("003-triads-e-flat-f-sharp.ly", 8),
               ("004-triads-g-b-flat.ly", 8), ("005-triads-b.ly", 2)]
# Lowest note of each group as printed for (major/minor/augmented, diminished).
ROOTS = [("c2", 0, "c2", 0), ("d2", -1, "c2", 1), ("d2", 0, "d2", 0), ("e2", -1, "d2", 1),
         ("e2", 0, "e2", 0), ("f2", 0, "f2", 0), ("f2", 1, "f2", 1), ("g2", 0, "g2", 0),
         ("a2", -1, "g2", 1), ("a2", 0, "a2", 0), ("b2", -1, "a2", 1), ("b2", 0, "b2", 0)]
NAMES = ["C", "D-Flat", "D", "E-Flat", "E", "F", "F-Sharp", "G", "A-Flat", "A", "B-Flat", "B"]
# (letter steps, semitones) of the third and fifth above the root.
QUALITY = {"Major": ((2, 4), (4, 7)), "Minor": ((2, 3), (4, 7)),
           "Diminished": ((2, 3), (4, 6)), "Augmented": ((2, 4), (4, 8))}
ENHARMONIC_AUG = {4: ((2, 4), (5, 8)), 11: ((2, 4), (5, 8))}  # E-G#-C, B-D#-G as printed
TRIAD_ORDER = [(0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (2, 1), (0, 2), (2, 1), (1, 1), (0, 1), (2, 0), (1, 0)]
SEVENTH_ORDER = [(t, 0) for t in range(4)] + [(t, 1) for t in range(4)] + [(0, 2)] + \
                [(t, 1) for t in (3, 2, 1, 0)] + [(t, 0) for t in (3, 2, 1)]
# Diminished seventh starts as printed (letter, alteration) and chord tones above them.
DIM_STARTS = [("c2", 0), ("c2", 1), ("d2", 0), ("d2", 1), ("e2", 0), ("f2", 0), ("f2", 1),
              ("g2", 0), ("g2", 1), ("a2", 0), ("a2", 1), ("b2", 0)]
# The source avoids double flats: the seventh is written as a diminished seventh or as a
# major sixth, and F diminished is spelled F-Ab-B-D.
DIM_SEVENTH = [5, 6, 5, 6, 5, 5, 6, 5, 6, 6, 6, 6]


def dim_tones(b):
    fifth = (3, 6) if b == 5 else (4, 6)
    return ((2, 3), fifth, (DIM_SEVENTH[b], 9))


DOM_STARTS = [("c2", 0), ("c2", 1), ("d2", 0), ("d2", 1), ("e2", 0), ("e2", 1), ("f2", 1),
              ("g2", 0), ("g2", 1), ("a2", 0), ("a2", 1), ("b2", 0)]
DOM_TONES = ((2, 3), (4, 6), (5, 8))


def spelled(base, alt, steps, semis, octave):
    r = ordinal(base)
    rs = r // 7 * 12 + NATURAL[r % 7] + alt
    o = r + steps + 7 * octave
    return (o, rs + semis + 12 * octave - (o // 7 * 12 + NATURAL[o % 7]))


def arpeggio(base, alt, tones, order):
    tones = [(0, 0)] + list(tones)
    return [spelled(base, alt, *tones[t], o) for t, o in order]


def triad(b):
    group, quality = b // 4, ["Major", "Minor", "Diminished", "Augmented"][b % 4]
    major_root, major_alt, dim_root, dim_alt = ROOTS[group]
    base, alt = (dim_root, dim_alt) if quality == "Diminished" else (major_root, major_alt)
    tones = ENHARMONIC_AUG.get(group, QUALITY[quality]) if quality == "Augmented" else QUALITY[quality]
    label = quality if quality in ("Diminished", "Augmented") else f"{NAMES[group]} {quality}"
    return arpeggio(base, alt, tones, TRIAD_ORDER), label


def lines(path):
    text = re.sub(r"%[^\n]*", "", path.read_text()).split(r"\absolute", 1)[1]
    return [chunk for chunk in text.split(r"\break") if re.search(r"\\clef", chunk)]


def check_file(name, count, bar_length, rules, final=None):
    errors, path = [], FOLDER / name
    if not path.is_file():
        return [f"cello Ch 9: missing {name}"]
    found, chunks = systems(path), lines(path)
    if len(found) != count or len(chunks) != count:
        return [f"cello Ch 9 {name}: expected {count} lines, found {len(found)}"]
    for k, (notes, chunk) in enumerate(zip(found, chunks)):
        bars = rules[2 * k:2 * k + 2]
        want = [n for notes_, _ in bars for n in notes_]
        if final and k == count - 1:
            want = want + [final]
        if notes != want:
            bad = next(i for i in range(min(len(notes), len(want)) + 1)
                       if i >= len(notes) or i >= len(want) or notes[i] != want[i])
            errors.append(f"cello Ch 9 {name} line {k + 1}: note {bad + 1} breaks the chord rule")
        labels = re.findall(r'\\positionMark\s+"([^"]*)"', chunk)
        if labels != [label for _, label in bars if label]:
            errors.append(f"cello Ch 9 {name} line {k + 1}: labels {labels}")
        if re.findall(r"\\clef\s+(\w+)", chunk) != ["bass"]:
            errors.append(f"cello Ch 9 {name} line {k + 1}: expected one bass clef")
        marks = len(re.findall(r"\^", chunk))
        if marks != bar_length * 2 + (1 if final and bar_length == 16 and k == count - 1 else 0):
            errors.append(f"cello Ch 9 {name} line {k + 1}: {marks} upper fingerings")
    return errors


def check() -> list[str]:
    errors = []
    triads = [triad(b) for b in range(48)]
    start = 0
    for name, count in TRIAD_FILES:
        final = (ordinal("b2"), 0) if name.startswith("005") else None
        errors += check_file(name, count, 12, triads[start:start + 2 * count], final)
        start += 2 * count
    dim = [(arpeggio(n, a, dim_tones(b), SEVENTH_ORDER), None) for b, (n, a) in enumerate(DIM_STARTS)]
    dom = [(arpeggio(n, a, DOM_TONES, SEVENTH_ORDER), None) for n, a in DOM_STARTS]
    errors += check_file("007-diminished-sevenths.ly", 6, 16, dim, (ordinal("c3"), 0))
    errors += check_file("008-dominant-sevenths.ly", 6, 16, dom, (ordinal("c3"), 0))
    return errors


if __name__ == "__main__":
    print("\n".join(check()) or "ok")
