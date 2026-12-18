"""Chapter 8 (cello): four-octave arpeggios (source PDF p61-73).

One file per key (C to B), eight lines each: Minor, Major, Augmented, Relative Minor Six,
Subdominant Six-four, Minor Subdominant Six-four, then the diminished and dominant sevenths of
the next key.  Bar 1 climbs four octaves through the chord tones from the lowest note (12 notes
for triads, 16 for sevenths); bar 2 starts on the top note and comes back down to the second
note.  The last line closes on a whole-note C3.
The check derives the chord tones of every line from its printed label, then verifies pitches,
spelling, the four-octave span, the key, the clefs and that every note has an upper fingering.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, LETTERS, ordinal, semitones, systems  # noqa: E402

FOLDER = BOOK / "ly" / "03-cello" / "08-four-octave-arpeggios"
# Page key, file, lowest note of the triads (C2..B2) with alteration, key of the sevenths and
# lowest note of the sevenths (the leading tone of the next key, enharmonic to the tonic).
KEYS = [
    ("c", "001-key-of-c.ly", ("c2", 0), "des", ("c2", 0)),
    ("des", "002-key-of-d-flat.ly", ("d2", -1), "d", ("c2", 1)),
    ("d", "003-key-of-d.ly", ("d2", 0), "ees", ("d2", 0)),
    ("ees", "004-key-of-e-flat.ly", ("e2", -1), "e", ("d2", 1)),
    ("e", "005-key-of-e.ly", ("e2", 0), "f", ("e2", 0)),
    ("f", "006-key-of-f.ly", ("f2", 0), "fis", ("e2", 1)),
    ("fis", "007-key-of-f-sharp.ly", ("f2", 1), "g", ("f2", 1)),
    ("g", "008-key-of-g.ly", ("g2", 0), "aes", ("g2", 0)),
    ("aes", "009-key-of-a-flat.ly", ("a2", -1), "a", ("g2", 1)),
    ("a", "010-key-of-a.ly", ("a2", 0), "bes", ("a2", 0)),
    ("bes", "011-key-of-b-flat.ly", ("b2", -1), "b", ("a2", 1)),
    ("b", "012-key-of-b.ly", ("b2", 0), "c", ("b2", 0)),
]
# Label suffix -> chord tones as (letter steps, semitones) above the lowest note.
TRIADS = [("Minor", ((2, 3), (4, 7))), ("Major", ((2, 4), (4, 7))),
          ("Augmented", ((2, 4), (4, 8))), ("Relative Minor Six", ((2, 4), (5, 9))),
          ("Subdominant Six-four", ((3, 5), (5, 9))),
          ("Minor Subdominant Six-four", ((3, 5), (5, 8)))]
# Sevenths of the next key N, from its leading tone: vii-7 (seventh printed as the enharmonic
# sixth, e.g. C Eb Gb A) and V7 from its third (C Eb Gb Ab).
SEVENTHS = [("Diminished Seventh of", ((2, 3), (4, 6), (5, 9))),
            ("Dominant Seventh of", ((2, 3), (4, 6), (5, 8)))]
FINAL = (ordinal("c3"), 0)
# Pitch classes of each chord: triads above the page tonic, sevenths above the next key N.
CLASSES = {"Minor": (0, 3, 7), "Major": (0, 4, 7), "Augmented": (0, 4, 8),
           "Relative Minor Six": (0, 4, 9), "Subdominant Six-four": (0, 5, 9),
           "Minor Subdominant Six-four": (0, 5, 8),
           "Diminished Seventh of": (11, 2, 5, 8), "Dominant Seventh of": (7, 11, 2, 5)}


def pitch_class(key):
    return (semitones((LETTERS.index(key[0]), 0)) + key.count("is") - key.count("es")) % 12


def key_name(key):
    """LilyPond key -> label spelling ('bes' -> 'B-Flat')."""
    word = {"is": "-Sharp", "es": "-Flat", "": ""}[key[1:]]
    return key[0].upper() + word


def arpeggio(low, tones):
    o0, a0 = ordinal(low[0]), low[1]
    root = semitones((o0, a0))
    up = []
    for octave in range(4):
        for steps, semis in ((0, 0),) + tones:
            o = o0 + steps + 7 * octave
            up.append((o, root + semis + 12 * octave - semitones((o, 0))))
    return up + [(o0 + 28, a0)] + up[:0:-1]


def raw_lines(path):
    text = re.sub(r"%[^\n]*", "", path.read_text()).split(r"\absolute", 1)[1]
    return [chunk for chunk in text.split(r"\break") if re.search(r"\\clef", chunk)]


def check() -> list[str]:
    errors = []
    for k, (key, name, low, next_key, low7) in enumerate(KEYS):
        path = FOLDER / name
        if not path.is_file():
            return errors + [f"cello Ch 8: missing {name}"]
        found, chunks = systems(path), raw_lines(path)
        if len(found) != 8 or len(chunks) != 8:
            errors.append(f"cello Ch 8 {name}: expected 8 lines, found {len(found)}")
            continue
        tonic = key_name(key)
        want = [(f"{tonic} {s}" if s in ("Minor", "Major") else s, key, low, t,
                 {(pitch_class(key) + c) % 12 for c in CLASSES[s]}) for s, t in TRIADS]
        want += [(f"{s} {key_name(next_key)}", next_key, low7, t,
                  {(pitch_class(next_key) + c) % 12 for c in CLASSES[s]}) for s, t in SEVENTHS]
        for i, (notes, chunk, (label, lkey, lo, tones, chord)) in enumerate(
                zip(found, chunks, want)):
            where = f"cello Ch 8 {name} line {i + 1} ({label})"
            labels = re.findall(r'\\textMark\s+\\markup\s+"([^"]*)"', chunk)
            if labels != [label]:
                errors.append(f"{where}: label {labels}")
            expect = arpeggio(lo, tones)
            if k == len(KEYS) - 1 and i == 7:
                expect.append(FINAL)
            if notes != expect:
                bad = next(j for j in range(min(len(notes), len(expect)) + 1)
                           if j >= len(notes) or j >= len(expect) or notes[j] != expect[j])
                errors.append(f"{where}: note {bad + 1} is not the expected chord tone")
            # Independent pitch-class test of the chord named by the label.
            n = len(tones) + 1
            pcs = {semitones(x) % 12 for x in notes[:8 * n]}
            if pcs != chord:
                errors.append(f"{where}: pitch classes {sorted(pcs)}, expected {sorted(chord)}")
            if semitones(notes[n * 4]) - semitones(notes[0]) != 48:
                errors.append(f"{where}: arpeggio does not span four octaves")
            keys = re.findall(r"\\key\s+([a-g](?:is|es)?)\s+\\major", chunk)
            if keys != [lkey]:
                errors.append(f"{where}: keys {keys}, expected {[lkey]}")
            clefs = re.findall(r"\\clef\s+(\w+)", chunk)
            if clefs != ["bass", "treble", "bass"]:
                errors.append(f"{where}: clefs {clefs}")
            if len(re.findall(r"\^", chunk)) < len(notes):
                errors.append(f"{where}: some notes lack an upper fingering")
    return errors


if __name__ == "__main__":
    print("\n".join(check()) or "ok")
