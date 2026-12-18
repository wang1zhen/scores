"""Chapter 6 (cello): arpeggios in one position, groups of twelve notes (source PDF p82-90).

Thirteen groups by lowest note, E2 up to E3, each in its own key.  Every bar arpeggiates one
chord shape over two octaves (seven notes up, five down).  Groups run through the cycle
major, minor, flat-sixth, augmented, relative-minor sixth, dominant seventh (no fifth),
six-four, minor six-four, 4-3 suspension, major; the first group starts at the minor.
129 bars on 65 lines (two bars per line), then a whole-note chord A2-E3-C#4-A4.
The check verifies pitches and spelling of every bar, the key and clef of every line and
that each note carries a fingering above.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, LETTERS, NATURAL, ordinal, systems  # noqa: E402

FOLDER = BOOK / "ly" / "03-cello" / "06-arpeggios-in-one-position"
FILES = [("001-e-f.ly", 6), ("002-f-f-sharp.ly", 8), ("003-f-sharp-a-flat.ly", 8),
         ("004-a-flat-b-flat.ly", 8), ("005-b-flat-b.ly", 8), ("006-b-c-sharp.ly", 8),
         ("007-c-sharp-d.ly", 8), ("008-d-e-flat.ly", 8), ("009-e.ly", 3)]
# Lowest note, its alteration and the key (LilyPond tonic, major).
GROUPS = [("e2", 0, "e"), ("f2", 0, "f"), ("f2", 1, "fis"), ("g2", 0, "g"), ("a2", -1, "aes"),
          ("a2", 0, "a"), ("b2", -1, "bes"), ("b2", 0, "b"), ("c3", 0, "c"), ("c3", 1, "cis"),
          ("d3", 0, "d"), ("e3", -1, "ees"), ("e3", 0, "e")]
# Upper chord tones as (letter steps, semitones) above the lowest note.
SHAPES = {"major": ((2, 4), (4, 7)), "minor": ((2, 3), (4, 7)), "flat sixth": ((2, 3), (5, 8)),
          "augmented": ((2, 4), (5, 8)), "relative minor six": ((2, 4), (5, 9)),
          "dominant seventh": ((2, 4), (6, 10)), "six-four": ((3, 5), (5, 9)),
          "minor six-four": ((3, 5), (5, 8)), "suspension": ((3, 5), (4, 7))}
CYCLE = ["major", "minor", "flat sixth", "augmented", "relative minor six", "dominant seventh",
         "six-four", "minor six-four", "suspension", "major"]
# Chord tone and octave of the twelve notes of a bar.
ORDER = [(0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (2, 1), (0, 2), (2, 1), (1, 1), (0, 1), (2, 0), (1, 0)]
FINAL = [(ordinal("a2"), 0), (ordinal("e3"), 0), (ordinal("c4"), 1), (ordinal("a4"), 0)]


def bar_rule(b):
    group = 0 if b <= 9 else (b - 10) // 10 + 1
    shape = CYCLE[b] if b <= 9 else CYCLE[(b - 10) % 10]
    return group, shape


def expected(b):
    group, shape = bar_rule(b)
    name, alt, _ = GROUPS[group]
    r = ordinal(name)
    rs = r // 7 * 12 + NATURAL[r % 7] + alt
    tones = [(0, 0)] + list(SHAPES[shape])
    notes = []
    for tone, octave in ORDER:
        steps, semis = tones[tone]
        o = r + steps + 7 * octave
        notes.append((o, rs + semis + 12 * octave - (o // 7 * 12 + NATURAL[o % 7])))
    return notes


def raw_lines(path):
    text = re.sub(r"%[^\n]*", "", path.read_text()).split(r"\absolute", 1)[1]
    return [chunk for chunk in text.split(r"\break") if re.search(r"\\clef", chunk)]


def check() -> list[str]:
    errors = []
    pitched, raw = [], []
    for name, count in FILES:
        path = FOLDER / name
        if not path.is_file():
            return [f"cello Ch 6: missing {name}"]
        found, chunks = systems(path), raw_lines(path)
        if len(found) != count or len(chunks) != count:
            errors.append(f"cello Ch 6 {name}: expected {count} lines, found {len(found)}")
        pitched += found
        raw += chunks
    if len(pitched) != 65:
        return errors + [f"cello Ch 6: expected 65 lines, found {len(pitched)}"]
    for k, (notes, chunk) in enumerate(zip(pitched, raw), start=1):
        bars = [b for b in (2 * k - 1, 2 * k) if b <= 129]
        want = [n for b in bars for n in expected(b)] + (FINAL if k == 65 else [])
        if notes != want:
            bad = next(i for i in range(min(len(notes), len(want)) + 1)
                       if i >= len(notes) or i >= len(want) or notes[i] != want[i])
            errors.append(f"cello Ch 6 line {k}: note {bad + 1} differs from the "
                          f"{' / '.join(bar_rule(b)[1] for b in bars)} rule")
        keys = re.findall(r"\\key\s+([a-g](?:is|es)?)\s+\\major", chunk)
        want_keys = []
        for b in bars:
            g = GROUPS[bar_rule(b)[0]][2]
            if not want_keys or want_keys[-1] != g:
                want_keys.append(g)
        if keys != want_keys:
            errors.append(f"cello Ch 6 line {k}: keys {keys}, expected {want_keys}")
        clefs = re.findall(r"\\clef\s+(\w+)", chunk)
        want_clefs = ["bass"] if k < 31 else ["bass", "tenor"] if k == 31 else ["tenor"]
        if clefs != want_clefs:
            errors.append(f"cello Ch 6 line {k}: clefs {clefs}, expected {want_clefs}")
        marks = len(re.findall(r"\^", chunk))
        if marks != 12 * len(bars):
            errors.append(f"cello Ch 6 line {k}: {marks} upper fingerings for {12 * len(bars)} notes")
    return errors


if __name__ == "__main__":
    print("\n".join(check()) or "ok")
