#!/usr/bin/env python3
"""Generate pitch-only Galamian patterns and check the existing Chapter 3."""
from __future__ import annotations

import argparse
from pathlib import Path
import re

BOOK = Path(__file__).resolve().parents[1]
LETTERS = "cdefgab"
NATURAL = [0, 2, 4, 5, 7, 9, 11]
# 132123456712 | 345671234567 | 176543217654 | 321765432132
DEGREES = [0, 2, 1, 0] + list(range(1, 22)) + list(range(20, -1, -1)) + [2, 1]
INTERVALS = {"major": [0, 2, 4, 5, 7, 9, 11],
             "harmonic-minor": [0, 2, 3, 5, 7, 8, 11],
             "melodic-minor": [0, 2, 3, 5, 7, 9, 11],
             "natural-minor": [0, 2, 3, 5, 7, 8, 10]}


def pitch_name(value: str) -> tuple[int, int]:
    match = re.fullmatch(r"([a-g])((?:is|es)*)", value)
    if not match:
        raise ValueError(f"Unsupported Dutch pitch spelling: {value}")
    return LETTERS.index(match[1]), match[2].count("is") - match[2].count("es")


def expected(tonic: str, octave: int, mode: str) -> list[tuple[int, int]]:
    base, alteration = pitch_name(tonic)
    root = octave * 12 + NATURAL[base] + alteration
    notes = []
    for index, degree in enumerate(DEGREES):
        intervals = INTERVALS["natural-minor" if mode == "melodic-minor" and index >= 24 else mode]
        ordinal = octave * 7 + base + degree
        target = root + degree // 7 * 12 + intervals[degree % 7]
        note_octave, letter = divmod(ordinal, 7)
        notes.append((ordinal, target - (note_octave * 12 + NATURAL[letter])))
    return notes


def lily_pitch(ordinal: int, alteration: int) -> str:
    octave, letter = divmod(ordinal, 7)
    return LETTERS[letter] + ("is" * alteration if alteration > 0 else "es" * -alteration) + ("'" * (octave - 3) if octave >= 3 else "," * (3 - octave))


def read_scale(source: str) -> tuple[str, list[tuple[int, int]]]:
    reference = re.search(r"\\relative\s+([a-g](?:is|es)*)([',]*)", source)
    key = re.search(r"\\key\s+([a-g](?:is|es)*)\s+\\(?:major|minor)", source)
    if not reference or not key:
        raise ValueError("Expected a simple relative scale with an explicit key")
    letter, _ = pitch_name(reference[1])
    previous = letter + 7 * (3 + reference[2].count("'") - reference[2].count(","))
    music = source[key.end():]
    music = re.sub(r'\\clef\s+(?:"[^"]+"|\w+)|\\bar\s+"[^"]*"|\\break|%[^\n]*', "", music)
    matches = list(re.finditer(r"(?<![A-Za-z\\])([a-g](?:is|es)*)([',]*)(?:[!?])?(?:\d+)?(?![A-Za-z])", music))
    notes = []
    for match in matches:
        letter, alteration = pitch_name(match[1])
        ordinal = previous + (letter - previous % 7 + 3) % 7 - 3
        ordinal += 7 * (match[2].count("'") - match[2].count(","))
        notes.append((ordinal, alteration))
        previous = ordinal
    return key[1], notes


def check_book() -> list[str]:
    errors, count = [], 0
    for directory in ["01-violin", "02-viola", "03-cello"]:
        sources = [p for p in sorted((BOOK / "ly" / directory / "03-three-octave-scales").glob("*.ly"))
                   if int(p.name[:3]) >= 4]
        if len(sources) != 36:
            errors.append(f"{directory}: expected 36 scales, found {len(sources)}")
        for path in sources:
            count += 1
            mode = "melodic-minor" if "melodic-minor" in path.name else "harmonic-minor" if "harmonic-minor" in path.name else "major"
            tonic, notes = read_scale(path.read_text())
            if len(notes) != 48:
                errors.append(f"{path.relative_to(BOOK)}: expected 48 pitches, found {len(notes)}")
                continue
            wanted = expected(tonic, notes[0][0] // 7, mode)
            for index, (actual, target) in enumerate(zip(notes, wanted), 1):
                if actual != target:
                    errors.append(f"{path.relative_to(BOOK)}: note {index}: {lily_pitch(*actual)} != {lily_pitch(*target)}")
    if not errors:
        print(f"Checked {count} scales: 48 pitches, degree order, spelling and ascending/descending modes")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("check")
    p = commands.add_parser("generate")
    p.add_argument("--tonic", required=True, help="Dutch pitch, e.g. g, cis, bes")
    p.add_argument("--octave", type=int, required=True, help="Scientific pitch octave of the tonic")
    p.add_argument("--mode", choices=["major", "melodic-minor", "harmonic-minor"], required=True)
    p.add_argument("--clef", choices=["treble", "alto", "bass"], default="treble")
    p.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if args.command == "check":
        errors = check_book()
        print("\n".join(errors)) if errors else None
        return bool(errors)
    if args.output.exists():
        parser.error("Output already exists; choose a new path")
    notes = expected(args.tonic, args.octave, args.mode)
    lines = []
    for index in range(0, 48, 12):
        lines.append("    " + " ".join(lily_pitch(*n) + "4" for n in notes[index:index + 12]) + '\n    \\bar "' + ("||" if index == 36 else "|") + '"')
        if index == 12:
            lines.append("    \\break")
    text = '\\version "2.24.4"\n\\include "ly/shared/three-octave-scale-example.ily"\n\n% Pitch-only draft; add instrument-specific clefs, fingerings and bowings.\n\\score { \\new Staff {\n  \\stemlessScales\n  \\clef ' + args.clef + '\n  \\key ' + args.tonic + ' \\' + ("major" if args.mode == "major" else "minor") + "\n" + "\n".join(lines) + "\n} }\n"
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(text)
    print(args.output)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
