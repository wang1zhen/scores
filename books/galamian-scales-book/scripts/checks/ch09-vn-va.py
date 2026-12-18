"""Chapter 9 (violin and viola): arpeggios on one string.

Triads: two bars per root, major, minor, diminished and augmented, roots
rising by half-steps from the open string (violin G, viola C) to the
F-sharp (viola B) above; each bar has twelve notes (up seven, down five).
A closing major bar and a whole-note tonic end the section.  The violin's
ossia gives C major, minor, diminished and augmented from the open string
and breaks off in D-flat major after seven notes.
Diminished sevenths: four chords from the open string up by half-steps,
two bars of eight notes each, then a whole note.
Dominant sevenths: twelve chords (violin G, C, F, B-flat, E-flat, A-flat,
D-flat, F-sharp, B, E, A, D; the viola a fifth lower), two bars of eight
notes each, then the tonic major triad over two bars and a whole note.
Every note must be a chord tone, and every arpeggio must stay on one
string: from the open string up to a tritone above its second octave
(the viola F-sharp group is in root position and reaches F-sharp 5).
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, CLEAN, LETTERS, NOTE, semitones  # noqa: E402

MAJOR, MINOR, DIM, AUG = (0, 4, 7), (0, 3, 7), (0, 3, 6), (0, 4, 8)
DIM7, DOM7 = (0, 3, 6, 9), (0, 4, 7, 10)

# Per instrument: folder, open string (semitones from C0), and the
# files with their number of printed lines.
INSTRUMENTS = {
    "01-violin": (7 + 36, {
        "triads": [("002-triads-1.ly", 6), ("003-triads-2.ly", 8), ("005-triads-3.ly", 9), ("006-triads-4.ly", 2)],
        "ossia": ("004-ossia.ly", 1),
        "dim": ("008-diminished-sevenths.ly", 3),
        "dom": [("010-dominant-sevenths-1.ly", 2), ("011-dominant-sevenths-2.ly", 7)],
        # Whole notes ending the diminished and dominant sections.
        "triads end": 7 + 36, "dim end": 2 + 48, "dom end": 7 + 36,
    }),
    "02-viola": (0 + 36, {
        "triads": [("002-triads-1.ly", 6), ("003-triads-2.ly", 8), ("004-triads-3.ly", 9), ("005-triads-4.ly", 2)],
        "ossia": None,
        "dim": ("007-diminished-sevenths.ly", 3),
        "dom": [("009-dominant-sevenths-1.ly", 2), ("010-dominant-sevenths-2.ly", 7)],
        "triads end": 0 + 36, "dim end": 7 + 36, "dom end": 0 + 36,
    }),
}
SPAN = 30  # open string up to a tritone above its second octave (viola F-sharp group)


def bars(path: Path):
    """(line, notes) for every bar; a bar ends at a bar line."""
    text = path.read_text().split(r"\absolute", 1)[1]
    text = re.sub(r"\\markup\s+(?:\\[\w-]+\s+(?:#-?[\d.]+\s+)?)*(?:\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}|\"[^\"]*\"|\\\w+)", " ", text)
    text = re.sub(r"\\(?:clef|key|time)\s+(?:\"[^\"]*\"|[a-g](?:is|es)*\s+\\(?:major|minor)|\w+)", " ", text)
    text = re.sub(r"[\^_-]\\\w+", " ", text)
    result = []
    for line, chunk in enumerate(text.split(r"\break"), 1):
        for bar in re.split(r"\\bar\s+\"[^\"]*\"", chunk):
            bar = CLEAN.sub(" ", bar)
            notes = []
            for m in NOTE.finditer(bar):
                alt = m["pitch"][1:]
                octave = 3 + m["octave"].count("'") - m["octave"].count(",")
                notes.append(semitones((octave * 7 + LETTERS.index(m["pitch"][0]), alt.count("is") - alt.count("es"))))
            if notes:
                result.append((line, notes))
    return result


def expected(base):
    """(name, root pitch class, chord, note count) per section."""
    pc = lambda n: (base + n) % 12  # noqa: E731
    triads = [(f"triads root +{r} {q}", pc(r), shape, 12)
              for r in range(12) for q, shape in zip(("major", "minor", "diminished", "augmented"), (MAJOR, MINOR, DIM, AUG))]
    triads += [("closing major", pc(0), MAJOR, 12), ("final whole note", pc(0), (0,), 1)]
    ossia = [(f"ossia C {q}", 0, shape, 12) for q, shape in zip(("major", "minor", "diminished", "augmented"), (MAJOR, MINOR, DIM, AUG))]
    ossia += [("ossia D-flat major (broken off)", 1, MAJOR, 7)]
    dim = [(f"diminished seventh +{r}", pc(r), DIM7, 8) for r in range(4) for _ in range(2)]
    dim += [("final whole note", None, None, 1)]
    dom = [(f"dominant seventh +{r}", pc(r), DOM7, 8) for r in (0, 5, 10, 3, 8, 1, 6, 11, 4, 9, 2, 7) for _ in range(2)]
    dom += [("closing major", pc(0), MAJOR, 8)] * 2 + [("final whole note", pc(0), (0,), 1)]
    return {"triads": triads, "ossia": ossia, "dim": dim, "dom": dom}


def check():
    errors = []
    for inst, (open_string, files) in INSTRUMENTS.items():
        folder = BOOK / "ly" / inst / "09-arpeggios-on-one-string"
        spec = expected(open_string)
        for section in ("triads", "ossia", "dim", "dom"):
            entry = files[section]
            if entry is None:
                continue
            entries = entry if isinstance(entry, list) else [entry]
            got = []
            for name, lines in entries:
                path = folder / name
                if not path.exists():
                    errors.append(f"{inst} {name}: missing")
                    continue
                found = bars(path)
                count = max((line for line, _ in found), default=0)
                if count != lines:
                    errors.append(f"{inst} {name}: {count} lines, expected {lines}")
                got += [(name, line, notes) for line, notes in found]
            want = spec[section]
            if len(got) != len(want):
                errors.append(f"{inst} {section}: {len(got)} bars, expected {len(want)}")
            for (name, line, notes), (label, root, shape, size) in zip(got, want):
                where = f"{inst} {name} line {line} ({label})"
                if len(notes) != size:
                    errors.append(f"{where}: {len(notes)} notes, expected {size}")
                if root is None:
                    if notes != [files[f"{section} end"]]:
                        errors.append(f"{where}: whole note {notes}, expected {files[f'{section} end']}")
                    continue
                tones = {(root + i) % 12 for i in shape}
                for n in notes:
                    if n % 12 not in tones:
                        errors.append(f"{where}: {n} is not a chord tone")
                    if not open_string <= n <= open_string + SPAN:
                        errors.append(f"{where}: {n} is off the {('G', 'C')[inst == '02-viola']} string")
                if size == 1 and notes != [files[f"{section} end"]]:
                    errors.append(f"{where}: whole note {notes}, expected {files[f'{section} end']}")
            if section != "ossia" and got and len(got[-1][2]) != 1:
                errors.append(f"{inst} {section}: does not end with a whole note")
    return errors


if __name__ == "__main__":
    problems = check()
    print("\n".join(problems) or "ok")
    sys.exit(1 if problems else 0)
