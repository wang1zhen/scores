"""Chapter 10 (cello): broken thirds (source PDF p80, p94, p10-14, p26-31).

In One Position (p80): C major, four bars of twelve notes per line. Bars 1-2 climb in thirds
(s+k, s+k+2) for k = 0..11, bars 3-4 come down (s+14-j, s+12-j) for j = 0..11. Lower
positions start on D2, F2, A2; higher positions on C3 and D3.
On One String (p94): the same contour from B3 on the A string, four lines.
Two Octaves (p10-14): 24 keys, seven bars of eight notes: up (s+k, s+k+2) k = 0..13, down
(s+14-j, s+12-j) j = 0..12, then (s+1, s+2); a whole-note C2 closes the section.
Three Octaves (p26-31): 24 keys, ten bars of eight notes: up k = 0..20, down
(s+21-j, s+19-j) j = 0..18; a whole-note E2 closes the section.
Melodic minor as printed in the source: going up, the seventh is always raised and the sixth
only when it is the lower note of a pair; going down the scale is natural minor. Every two-octave minor scale
ends with the lowered second leading up to the minor third (PDF pp. 10–14).
Every key is checked for its pitches and spelling, every bar for its length, every file for
its line count, labels and the clef at the start of each line.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, LETTERS, NATURAL, ordinal, systems  # noqa: E402
from exercises import CLEAN, NOTE  # noqa: E402

FOLDER = BOOK / "ly" / "03-cello" / "10-broken-thirds"
TAG = "cello Ch 10"

# (label, tonic, alteration, mode, tonic octave)
KEYS = [("C Major", "c", 0, "major"), ("A Melodic Minor", "a", 0, "minor"),
        ("F Major", "f", 0, "major"), ("D Melodic Minor", "d", 0, "minor"),
        ("B-Flat Major", "b", -1, "major"), ("G Melodic Minor", "g", 0, "minor"),
        ("E-Flat Major", "e", -1, "major"), ("C Melodic Minor", "c", 0, "minor"),
        ("A-Flat Major", "a", -1, "major"), ("F Melodic Minor", "f", 0, "minor"),
        ("D-Flat Major", "d", -1, "major"), ("B-Flat Melodic Minor", "b", -1, "minor"),
        ("F-Sharp Major", "f", 1, "major"), ("D-Sharp Melodic Minor", "d", 1, "minor"),
        ("B Major", "b", 0, "major"), ("G-Sharp Melodic Minor", "g", 1, "minor"),
        ("E Major", "e", 0, "major"), ("C-Sharp Melodic Minor", "c", 1, "minor"),
        ("A Major", "a", 0, "major"), ("F-Sharp Melodic Minor", "f", 1, "minor"),
        ("D Major", "d", 0, "major"), ("B Melodic Minor", "b", 0, "minor"),
        ("G Major", "g", 0, "major"), ("E Melodic Minor", "e", 0, "minor")]
MAJOR = [0, 2, 4, 5, 7, 9, 11]
MINOR = [0, 2, 3, 5, 7, 8, 10]

# file, key indices, number of lines, final whole note
TWO = [("006-two-octaves-c-d.ly", range(0, 4), 6, None),
       ("007-two-octaves-b-flat-f.ly", range(4, 10), 9, None),
       ("008-two-octaves-d-flat-g-sharp.ly", range(10, 16), 9, None),
       ("009-two-octaves-e-b.ly", range(16, 22), 9, None),
       ("010-two-octaves-g-e.ly", range(22, 24), 3, "c2")]
THREE = [("011-three-octaves-c-f.ly", range(0, 3), 6, None),
         ("012-three-octaves-d-e-flat.ly", range(3, 7), 8, None),
         ("013-three-octaves-c-d-flat.ly", range(7, 11), 8, None),
         ("014-three-octaves-b-flat-b.ly", range(11, 15), 8, None),
         ("015-three-octaves-g-sharp-a.ly", range(15, 19), 8, None),
         ("016-three-octaves-f-sharp-e.ly", range(19, 24), 10, "e2")]


def spell(key, o, asc, lower):
    """(ordinal, alteration) of diatonic ordinal o in the key."""
    _, tonic, talt, mode = KEYS[key]
    t = LETTERS.index(tonic)
    degree = (o - t) % 7
    steps = MAJOR if mode == "major" else MINOR
    semis = NATURAL[t] + talt + steps[degree]
    if mode == "minor" and asc and (degree == 6 or (degree == 5 and lower)):
        semis += 1
    return (o, (semis - NATURAL[o % 7] + 6) % 12 - 6)


def scale(key, section):
    s = 14 + LETTERS.index(KEYS[key][1])  # tonic in octave 2
    top = 14 if section == "two" else 21
    up = [(s + k, s + k + 2) for k in range(top)]
    down = [(s + top - j, s + top - 2 - j) for j in range(top - 1 if section == "two" else top - 2)]
    if section == "two":
        down.append((s + 1, s + 2))
    notes = []
    for pairs, asc in ((up, True), (down, False)):
        for a, b in pairs:
            notes += [spell(key, a, asc, a < b), spell(key, b, asc, b < a)]
    if section == "two" and KEYS[key][3] == "minor":
        degree, alteration = notes[-2]
        notes[-2] = degree, alteration - 1
    return notes


def twelve(start):
    s = ordinal(start)
    up = [n for k in range(12) for n in (s + k, s + k + 2)]
    down = [n for j in range(12) for n in (s + 14 - j, s + 12 - j)]
    return [(n, 0) for n in up + down]


def bars(path):
    """Note count of every bar (segments between bar lines)."""
    text = path.read_text().split(r"\absolute", 1)[1]
    text = re.sub(r"\\markup\s+(?:\\[\w-]+\s+(?:#-?[\d.]+\s+)?)*(?:\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}|\"[^\"]*\"|\\\w+)", " ", text)
    text = re.sub(r"\\(?:clef|key|positionMark)\s+(?:\"[^\"]*\"|[a-g](?:is|es)*\s+\\(?:major|minor)|\w+)", " ", text)
    text = re.sub(r"[\^_-]\\\w+", " ", text)
    counts = []
    for seg in re.split(r'\\bar\s+"[^"]*"', text):
        n = len(NOTE.findall(CLEAN.sub(" ", seg)))
        if n:
            counts.append(n)
    return counts


def lines(path):
    text = re.sub(r"%[^\n]*", "", path.read_text()).split(r"\absolute", 1)[1]
    return [chunk for chunk in text.split(r"\break") if re.search(r"[a-g]", CLEAN.sub(" ", chunk))]


def compare(name, notes, want):
    if notes == want:
        return []
    bad = next(i for i in range(min(len(notes), len(want)) + 1)
               if i >= len(notes) or i >= len(want) or notes[i] != want[i])
    return [f"{TAG} {name}: note {bad + 1} of {len(want)} breaks the broken-third pattern or key spelling"]


def check_file(name, want, count, labels, bar_length, final_bar=False, clefs=None):
    path = FOLDER / name
    if not path.is_file():
        return [f"{TAG}: missing {name}"]
    found, chunks = systems(path), lines(path)
    errors = []
    if len(found) != count or len(chunks) != count:
        errors.append(f"{TAG} {name}: expected {count} lines, found {len(found)}")
    errors += compare(name, [n for line in found for n in line], want)
    got = [m for c in chunks for m in re.findall(r'\\positionMark\s+"([^"]*)"', c)]
    if got != labels:
        errors.append(f"{TAG} {name}: labels {got}")
    for k, chunk in enumerate(chunks):
        first = re.search(r"\\clef\s+(\w+)", chunk)
        note = re.search(r"(?<![\\\w])[a-g](?:is|es)*[',]*\d", chunk)
        if not first or (note and first.start() > note.start()):
            errors.append(f"{TAG} {name} line {k + 1}: no clef at the start")
        elif clefs and first.group(1) != clefs[k]:
            errors.append(f"{TAG} {name} line {k + 1}: starts with {first.group(1)} clef")
    counts = bars(path)
    expect = len(want) // bar_length * [bar_length] + ([1] if final_bar else [])
    if final_bar:
        expect = (len(want) - 1) // bar_length * [bar_length] + [1]
    if counts != expect:
        errors.append(f"{TAG} {name}: bar lengths {counts}")
    return errors


def check() -> list[str]:
    errors = []
    lower = [n for s in ("d2", "f2", "a2") for n in twelve(s)]
    higher = [n for s in ("c3", "d3") for n in twelve(s)]
    errors += check_file("002-one-position-lower.ly", lower, 3, [], 12, clefs=["bass"] * 3)
    errors += check_file("003-one-position-higher.ly", higher, 2, [], 12, clefs=["bass"] * 2)
    errors += check_file("004-one-string.ly", twelve("b3") * 4, 4, ["A-String"] * 4, 12,
                         clefs=["treble"] * 4)
    for section, files in (("two", TWO), ("three", THREE)):
        for name, keys, count, final in files:
            want = [n for k in keys for n in scale(k, section)]
            if final:
                want.append((ordinal(final), 0))
            errors += check_file(name, want, count, [KEYS[k][0] for k in keys], 8,
                                 final_bar=bool(final))
    return errors


if __name__ == "__main__":
    print("\n".join(check()) or "ok")
