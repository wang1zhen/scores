"""Chapter 14. Count intervals in semitones, including the turn at the barline."""
import re
from itertools import accumulate, cycle, islice

from exercises import BOOK, INSTRUMENTS, semitones, systems


def sequence(root, steps, count):
    ascent = list(accumulate(islice(cycle(map(int, steps)), count), initial=root))
    return ascent + ascent[-2:0:-1]


def expected(instrument):
    cello = instrument == "03-cello"
    root = {"01-violin": 43, "02-viola": 36, "03-cello": 24}[instrument]
    # (semitone offset above the lowest string, repeating interval cell)
    nine = [(i, "221") for i in range(4)]
    nine += [(0, "2122"), (0, "1222"), (0, "212122"), (0, "122212"), (0, "2212121")]
    if not cello:
        nine.append((1, "2212121"))
    nine.append((2, "1311311"))
    twelve = [(i, "22122") for i in range(4)] + [(0, "21213"), (3, "21213")]
    for offset, steps in nine + twelve:
        length = 27 if (offset, steps) in nine else 24
        notes = sequence(root + offset, steps, length)
        # The small parenthesized note respells the preceding pitch.
        if not cello and (offset, steps) == twelve[0]:
            notes.insert(36, notes[35])
        yield notes[:length]
        yield notes[length:]

    for steps, count in (("34", 4), ("43", 4), ("334", 4 if cello else 3), ("343", 4),
                         ("344", 4), ("335", 4), ("443", 4), ("355", 4)):
        start = root + (2 if steps in ("34", "43", "334", "343") else 0)
        for i in range(count):
            notes = sequence(start + i, steps, 12)
            if not cello and steps == "43" and i == 2:
                notes.insert(8, notes[7])
            if not cello and steps == "355":
                # Violin and viola repeat the last pair across the barline.
                notes[12] = notes[10]
            yield notes

    for steps, count in (("554", 6), ("5", 5)):
        for i in range(count):
            notes = sequence(root + i, steps, 9)
            if steps == "5" and i == 3 and not cello:
                notes.insert(5, notes[4])
            if steps == "5" and i == 4:
                chord = [0, 7, 16, 24] if cello else [4, 14, 19, 29]
                notes.extend(root + degree for degree in chord)
            yield notes


def check():
    errors = []
    for instrument in INSTRUMENTS:
        folder = BOOK / "ly" / instrument / "14-non-traditional-scales-arpeggios"
        paths = sorted(folder.glob("*.ly"))
        label = f"{instrument} Ch 14"
        if [p.name[:3] for p in paths] != [f"{i:03}" for i in range(1, 13)]:
            errors.append(f"{label}: expected examples 001–012")
        actual = [(path, i, list(map(semitones, row)))
                  for path in paths for i, row in enumerate(systems(path), 1)]
        rows = list(expected(instrument))
        if len(rows) != len(actual):
            errors.append(f"{label}: expected {len(rows)} systems, found {len(actual)}")
        for (path, i, row), target in zip(actual, rows):
            if row != target:
                errors.append(f"{label}: check intervals in {path.name}, system {i}")
        text = "\n".join(p.read_text() for p in paths)
        cello = instrument == "03-cello"
        if text.count(r"\parenthesize") != (0 if cello else 3):
            errors.append(f"{label}: check parenthesized enharmonic notes")
        # The second version raises the third note of each cell one semitone.
        # On viola the B-flat as well as the E-flat needs a natural.
        signs = re.findall(r'\\musicglyph "accidentals\.(\w+)"', text)
        ascent = ["natural"] * (2 if instrument == "02-viola" else 1)
        ascent += ["sharp"] * (7 - len(ascent))
        if signs != ([] if cello else ascent + ascent[::-1]):
            errors.append(f"{label}: check alternate accidentals in scale 6")
        if cello and re.search(r"\bc,4?[\^_][1-4]", text):
            errors.append(f"{label}: the lowest C must be an open string")
    return errors
