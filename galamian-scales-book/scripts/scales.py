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


# Named groups keep pitch spelling and octave separate from fingerings.
NOTE = re.compile(r"(?<![A-Za-z\\])(?P<pitch>[a-g](?:is|es)*)(?P<octave>[',]*)[!?]?\d*(?![A-Za-z])")


def read_scale(source: str) -> tuple[str, list[tuple[int, int]]]:
    reference = re.search(r"\\relative\s+([a-g](?:is|es)*)([',]*)", source)
    key = re.search(r"\\key\s+([a-g](?:is|es)*)\s+\\(?:major|minor)", source)
    if not reference or not key:
        raise ValueError("Expected a simple relative scale with an explicit key")
    letter, _ = pitch_name(reference[1])
    previous = letter + 7 * (3 + reference[2].count("'") - reference[2].count(","))
    music = source[key.end():]
    music = re.sub(r'\\clef\s+(?:"[^"]+"|\w+)|\\bar\s+"[^"]*"|\\break|%[^\n]*', "", music)
    matches = NOTE.finditer(music)
    notes = []
    for match in matches:
        letter, alteration = pitch_name(match["pitch"])
        ordinal = previous + (letter - previous % 7 + 3) % 7 - 3
        ordinal += 7 * (match["octave"].count("'") - match["octave"].count(","))
        notes.append((ordinal, alteration))
        previous = ordinal
    return key[1], notes


# A row starts with a finger, optionally followed by alternatives and cues.
FINGER_ROW = r"(?:[0-4]|\([0-4]\))(?: (?:\([0-4]\)|[ACDEGR]))*"
FINGER_ROWS = re.compile(rf'(?<=_)\\markup \\fingerRows "(?:{FINGER_ROW})?" "{FINGER_ROW}"')
# Each note has at most one attachment per side. The two lower rows
# share one attachment, including when the second fingering is blank.
MARK = re.compile(
    r'([\^_])([0-4]|' + FINGER_ROWS.pattern +
    r'|\\markup \\fontsize #-3 \\bold (?:\\center-column \{[^}]+\}|(?:\\\w+ )?"[^"]+"))'
)


def check_fingering_rows() -> list[str]:
    errors = []
    for path in (BOOK / "ly").rglob("*.ly"):
        for line, source in enumerate(path.read_text().splitlines(), 1):
            music = source.partition("%")[0]
            if re.search(r'\\underline\s+"?\(?[0-4]', music) or r"\fingerRows" in FINGER_ROWS.sub("", music):
                errors.append(f"{path.relative_to(BOOK)}:{line}: use "
                              r'_\markup \fingerRows "second" "third" for third fingerings')
    return errors


def check_acceleration(folder: Path) -> list[str]:
    """Compare each printed bow with the 48-note cycle in the demo's written G."""
    path = folder / "003-acceleration-exercise-demo.ly"
    if not path.exists():
        return [f"{path}: missing acceleration exercise"]
    source = path.read_text()
    instrument = folder.parent.name
    lengths = [4, 6, 8, 12, 24]
    if instrument != "01-violin":
        lengths = [2, 3] + lengths
    music = source.split(r"\numericTimeSignature", 1)[1]
    # Remove non-musical parentheses, including those used by Scheme.
    music = re.sub(r'%[^\n]*|"[^"]*"|\\set Timing\.[^\n]*', '', music)
    errors = []
    attacks = list(NOTE.finditer(music))
    if len(attacks) != 48 * len(lengths):
        return [f"{path}: unexpected acceleration length {len(attacks)}"]
    _, pitches = read_scale(source)
    if pitches != expected("g", 3, "major") * len(lengths):
        errors.append(f"{path}: acceleration differs from the three-octave cycle")
    for i, attack in enumerate(attacks):
        width = lengths[i // 48]
        end = attacks[i + 1].start() if i+1 < len(attacks) else len(music)
        marks = music[attack.end():end]
        slur = "(" if i % width == 0 else ")" if i % width == width - 1 else ""
        bow = []
        if instrument == "02-viola" and i < 6:
            bow = ["upbow" if i % 2 else "downbow"]
        if re.sub(r"[^()]", "", marks) != slur or re.findall(r"\\(upbow|downbow)", marks) != bow:
            errors.append(f"{path}: check bow at note {i+1}")
    return errors


def check_book() -> list[str]:
    errors, count = check_fingering_rows(), 0
    for directory, total, lowest in [("01-violin", 37, 43), ("02-viola", 36, 36), ("03-cello", 38, 24)]:
        sources = [p for p in sorted((BOOK / "ly" / directory / "03-three-octave-scales").glob("*.ly"))
                   if int(p.name[:3]) >= 4]
        if [int(p.name[:3]) for p in sources] != list(range(4, 4 + total)):
            errors.append(f"{directory}: expected {total} consecutive examples, found {len(sources)}")
        errors.extend(check_acceleration(BOOK / "ly" / directory / "03-three-octave-scales"))
        for path in sources:
            count += 1
            mode = "melodic-minor" if "melodic-minor" in path.name else "harmonic-minor" if "harmonic-minor" in path.name else "major"
            source = path.read_text()
            tonic, notes = read_scale(source)
            # Both minor forms keep the printed flat signatures in all three books.
            flat_keys = {"b-flat": "bes", "e-flat": "ees"}
            printed = next((key for name, key in flat_keys.items() if name in path.name), None)
            if tonic in ("ais", "dis") or (printed and printed != tonic):
                errors.append(f"{path}: check the printed minor key and heading")
            halves = source.split(r"\break")
            if len(halves) != 2 or not all(re.search(r"[\^_](?:[0-4]|\\markup)", h) for h in halves):
                errors.append(f"{path.relative_to(BOOK)}: missing fingering on ascent or descent")
            if len(notes) != 48:
                errors.append(f"{path.relative_to(BOOK)}: expected 48 pitches, found {len(notes)}")
                continue
            # An open string must match the instrument and sounding octave.
            music = source.split(r"\key ", 1)[1].split("\n", 1)[1]
            music = re.sub(r'%[^\n]*|\\clef\s+\w+', '', music)
            for index, attack in enumerate(NOTE.finditer(music), 1):
                end = attack.end()
                while mark := MARK.match(music, end):
                    end = mark.end()
                if "0" not in music[attack.end():end]:
                    continue
                ordinal, alteration = notes[index-1]
                pitch = ordinal // 7 * 12 + NATURAL[ordinal % 7] + alteration
                if pitch - lowest not in (0, 7, 14, 21):
                    errors.append(f"{path.relative_to(BOOK)}: note {index}: invalid open string")
            wanted = expected(tonic, notes[0][0] // 7, mode)
            for index, (actual, target) in enumerate(zip(notes, wanted), 1):
                if actual != target:
                    errors.append(f"{path.relative_to(BOOK)}: note {index}: {lily_pitch(*actual)} != {lily_pitch(*target)}")
    if not errors:
        print(f"Checked {count} examples: pitches, modes, fingering coverage and open strings")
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
