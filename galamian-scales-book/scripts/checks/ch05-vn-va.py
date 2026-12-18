"""Chapter 5 (violin, viola): four-octave scales in groups of eight.

Line 1 rises from the tonic (octave 3) through four octaves and turns down
three steps (32 notes); line 2 continues down to the second degree (24
notes). The melodic minor rises melodic and falls natural. The last scale of
each part ends on a whole-note tonic.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from exercises import BOOK, ordinal, semitones, systems  # noqa: E402

FORMS = {"major": [0, 2, 4, 5, 7, 9, 11], "harmonic": [0, 2, 3, 5, 7, 8, 11],
         "melodic": [0, 2, 3, 5, 7, 9, 11], "natural": [0, 2, 3, 5, 7, 8, 10]}
FOLDER = "05-four-octave-scales"
KEYS = {"01-violin": [("g", 0, "g"), ("a-flat", -1, "a"), ("g-sharp", 1, "g"), ("a", 0, "a"), ("b-flat", -1, "b")],
        "02-viola": [("c", 0, "c"), ("d-flat", -1, "d"), ("c-sharp", 1, "c"), ("d", 0, "d"), ("e-flat", -1, "e")]}
# Major keys and minor keys in the order of the source (minors of the flat key are spelled sharp).
ORDER = {"01-violin": [("g", "major"), ("g", "harmonic"), ("g", "melodic"), ("a-flat", "major"),
                       ("g-sharp", "harmonic"), ("g-sharp", "melodic"), ("a", "major"), ("a", "harmonic"),
                       ("a", "melodic"), ("b-flat", "major"), ("b-flat", "harmonic"), ("b-flat", "melodic")],
         "02-viola": [("c", "major"), ("c", "harmonic"), ("c", "melodic"), ("d-flat", "major"),
                      ("c-sharp", "harmonic"), ("c-sharp", "melodic"), ("d", "major"), ("d", "harmonic"),
                      ("d", "melodic"), ("e-flat", "major"), ("e-flat", "harmonic"), ("e-flat", "melodic")]}
SUFFIX = {"major": "major", "harmonic": "harmonic-minor", "melodic": "melodic-minor"}


def note(tonic, deg, form):
    o, alt = tonic
    target = semitones(tonic) + 12 * (deg // 7) + FORMS[form][deg % 7]
    return (o + deg, target - semitones((o + deg, 0)))


def expected(tonic, mode):
    up = "major" if mode == "major" else mode
    down = "natural" if mode == "melodic" else up
    line1 = [note(tonic, d, up) for d in range(29)] + [note(tonic, d, down) for d in (27, 26, 25)]
    line2 = [note(tonic, d, down) for d in range(24, 0, -1)]
    return line1, line2


def check() -> list[str]:
    errors = []
    for inst, order in ORDER.items():
        keys = {slug: (letter, alt) for slug, alt, letter in KEYS[inst]}
        folder = BOOK / "ly" / inst / FOLDER
        found = sorted(p.name for p in folder.glob("[0-9][0-9][0-9]-*-scale.ly"))
        wanted = [f"{n:03d}-{slug}-{SUFFIX[mode]}-scale.ly" for n, (slug, mode) in enumerate(order, 2)]
        if found != wanted:
            errors.append(f"{inst} Ch 5: scale files differ from the expected list")
            continue
        for k, (name, (slug, mode)) in enumerate(zip(wanted, order)):
            letter, alt = keys[slug]
            tonic = (ordinal(letter + "3"), alt)
            lines = systems(folder / name)
            line1, line2 = expected(tonic, mode)
            if k == len(order) - 1:
                line2 = line2 + [tonic]  # closing whole-note tonic
            if len(lines) != 2:
                errors.append(f"{inst} Ch 5 {name}: expected 2 lines, found {len(lines)}")
                continue
            for n, (got, want) in enumerate(zip(lines, (line1, line2)), 1):
                if got != want:
                    bad = next((i for i, (g, w) in enumerate(zip(got, want)) if g != w), min(len(got), len(want)))
                    errors.append(f"{inst} Ch 5 {name} line {n}: note {bad + 1} differs from the "
                                  f"four-octave {mode} scale ({len(got)} notes, expected {len(want)})")
    return errors
