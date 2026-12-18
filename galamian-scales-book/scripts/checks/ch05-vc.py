"""Chapter 5 (cello): four-octave scales in all twelve keys, plus the alternate fingering examples.

Every scale rises 29 notes from the tonic in the second octave and falls 27 notes (56 notes in
groups of eight; the last scale adds the final tonic).  Melodic minor falls as natural minor.
Each key signature must match the scale, and a printed "0" must fall on an open string.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, LETTERS, NATURAL, NOTE, semitones, systems  # noqa: E402

FOLDER = BOOK / "ly" / "03-cello" / "05-four-octave-scales"
MODES = {"major": [0, 2, 4, 5, 7, 9, 11], "harmonic-minor": [0, 2, 3, 5, 7, 8, 11],
         "melodic-minor": [0, 2, 3, 5, 7, 9, 11], "natural-minor": [0, 2, 3, 5, 7, 8, 10]}
# Printed order: C, C-Sharp, D, ... B; minor keys of A-flat are spelled G-sharp.
TONICS = ["c", "cis", "d", "ees", "e", "f", "fis", "g", "aes", "a", "bes", "b"]
MINOR = {"aes": "gis"}
OPEN = {semitones((2 * 7, 0)), semitones((2 * 7 + 4, 0)), semitones((3 * 7 + 1, 0)), semitones((3 * 7 + 5, 0))}


def scale(tonic, mode, up=29, down=27):
    letter = LETTERS.index(tonic[0])
    alt = tonic[1:].count("is") - tonic[1:].count("es")
    root = 2 * 12 + NATURAL[letter] + alt
    degrees = list(range(up)) + list(range(up - 2, up - 2 - down, -1))
    notes = []
    for i, d in enumerate(degrees):
        steps = MODES["natural-minor" if mode == "melodic-minor" and i >= up else mode]
        o = 2 * 7 + letter + d
        target = root + d // 7 * 12 + steps[d % 7]
        notes.append((o, target - semitones((o, 0))))
    return notes


def zero_marks(path):
    """Pitches (semitones) of the notes carrying a printed 0 in either row."""
    text = re.sub(r"%[^\n]*", "", path.read_text()).split(r"\absolute", 1)[1]
    masked = re.sub(r'"[^"]*"|\\[A-Za-z-]+|#\S+', lambda m: "X" * len(m.group()), text)
    hits = list(NOTE.finditer(masked))
    result = []
    for k, m in enumerate(hits):
        end = hits[k + 1].start() if k + 1 < len(hits) else len(text)
        if re.search(r'[\^_]0\b|"\(?0\)?"', text[m.end():end]):
            name, alt = m["pitch"][0], m["pitch"][1:]
            o = (3 + m["octave"].count("'") - m["octave"].count(",")) * 7 + LETTERS.index(name)
            result.append(semitones((o, alt.count("is") - alt.count("es"))))
    return result


def check() -> list[str]:
    errors, lines = [], 0
    expected = [(t, m) for t in TONICS for m in ("major", "harmonic-minor", "melodic-minor")]
    files = sorted(FOLDER.glob("0[0-4][0-9]-*.ly"))
    scales = [p for p in files if 2 <= int(p.name[:3]) <= 37]
    alternates = [p for p in files if 38 <= int(p.name[:3]) <= 41]
    if len(scales) != 36 or len(alternates) != 4:
        return [f"cello Ch 5: expected 36 scales and 4 alternate examples, found {len(scales)} and {len(alternates)}"]
    for k, (path, (tonic, mode)) in enumerate(zip(scales, expected)):
        name = f"cello Ch 5 {path.name}"
        if mode != "major":
            tonic = MINOR.get(tonic, tonic)
        if mode not in path.name:
            errors.append(f"{name}: expected a {mode} scale")
        key = f"{tonic} \\{'major' if mode == 'major' else 'minor'}"
        source = path.read_text()
        if len(re.findall(r"\\key " + re.escape(key), source)) != 2:
            errors.append(f"{name}: each line needs \\key {key}")
        got = systems(path)
        lines += len(got)
        last = k == len(expected) - 1
        want = scale(tonic, mode)
        if [len(g) for g in got] != [32, 24 + last]:
            errors.append(f"{name}: expected 32 + {24 + last} notes, found {[len(g) for g in got]}")
            continue
        flat = got[0] + got[1]
        if last:
            want = want + [want[0]]
        for i, (a, b) in enumerate(zip(flat, want)):
            if a != b:
                errors.append(f"{name}: note {i + 1} is {a}, expected {b}")
        for line in source.split(r"\break"):
            if not re.search(r"[\^_](?:[0-4]|\\markup)", line):
                errors.append(f"{name}: a line without fingering")
        for pitch in zero_marks(path):
            if pitch not in OPEN:
                errors.append(f"{name}: a 0 on a pitch that is not an open string")
    for path, (tonic, mode) in zip(alternates, [("c", "major"), ("d", "major"),
                                                ("d", "harmonic-minor"), ("d", "melodic-minor")]):
        got = systems(path)
        lines += len(got)
        if got != [scale(tonic, mode)[:32]]:
            errors.append(f"cello Ch 5 {path.name}: pitches differ from the first 32 notes of the scale")
        if not re.search(r"\\etcMark", path.read_text()):
            errors.append(f"cello Ch 5 {path.name}: missing etc.")
    if lines != 76:
        errors.append(f"cello Ch 5: expected 76 lines, found {lines}")
    return errors
