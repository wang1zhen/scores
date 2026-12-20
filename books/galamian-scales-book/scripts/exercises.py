#!/usr/bin/env python3
"""Pitch checks for the stemless exercises of the remaining chapters.

Each check reads the numbered LilyPond files of one chapter (absolute pitch
entry) and compares every line with the pattern printed in the sources.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

from staff_sizes import prepare_examples

BOOK = Path(__file__).resolve().parents[1]
LETTERS = "cdefgab"
NATURAL = [0, 2, 4, 5, 7, 9, 11]
INSTRUMENTS = ("01-violin", "02-viola", "03-cello")

# A pitch token in absolute mode, not part of a command or markup string.
NOTE = re.compile(r"(?<![A-Za-z\\\"#-])(?P<pitch>[a-g](?:isis|eses|is|es)?)(?P<octave>[',]*)(?P<duration>\d+\.?)?(?![A-Za-z\"])")
CLEAN = re.compile(r'%[^\n]*|"[^"]*"|\\[A-Za-z]+(?:\.[A-Za-z-]+)*|#[^\s]+|\{|\}')


def ordinal(name: str) -> int:
    return int(name[1:]) * 7 + LETTERS.index(name[0])


def semitones(note: tuple[int, int]) -> int:
    o, alt = note
    return o // 7 * 12 + NATURAL[o % 7] + alt


def music(path: Path) -> str:
    """The music of the first staff with comments, strings and commands removed."""
    text = path.read_text()
    text = text.split(r"\absolute", 1)[1]
    # Drop markups and arguments of commands that take pitch-like words.
    text = re.sub(r"\\markup\s+(?:\\[\w-]+\s+(?:#-?[\d.]+\s+)?)*(?:\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}|\"[^\"]*\"|\\\w+)", " ", text)
    text = re.sub(r"\\(?:clef|key|time|ottava|textMark|positionMark|bar)\s+(?:\"[^\"]*\"|#-?\d+|[a-g](?:is|es)*\s+\\(?:major|minor)|\w+)", " ", text)
    text = re.sub(r"[\^_-]\\\w+", " ", text)
    return text


def systems(path: Path) -> list[list[tuple[int, int]]]:
    result = []
    for chunk in music(path).split(r"\break"):
        chunk = CLEAN.sub(" ", chunk)
        notes = []
        for m in NOTE.finditer(chunk):
            name, alt = m["pitch"][0], m["pitch"][1:]
            alteration = alt.count("is") - alt.count("es")
            octave = 3 + m["octave"].count("'") - m["octave"].count(",")
            notes.append((octave * 7 + LETTERS.index(name), alteration))
        if notes:
            result.append(notes)
    return result


def check_contents() -> list[str]:
    """Every instrument chapter and every numbered example belongs in the book."""
    errors = []
    book = (BOOK / "galamian-scales.lytex").read_text()
    chapters = re.findall(r"\\input\{lytex/(0[123][^}]+\.lytex)\}", book)
    order = [(instrument, f"{n:02}") for instrument in INSTRUMENTS for n in range(1, 15)]
    if [(Path(c).parent.name, Path(c).name[:2]) for c in chapters] != order:
        errors.append("Expected chapters 01–14 for violin, viola and cello in that order")
    for chapter in chapters:
        path = BOOK / "lytex" / chapter
        if not path.is_file():
            errors.append(f"Missing chapter {chapter}")
            continue
        text = re.sub(r"%[^\n]*", "", path.read_text())
        files = set(re.findall(r"\\lilypondfile(?:\[[^]]*\])?\{([^}]+)\}", text))
        if not files or "TBD" in text or text.count(r"\chapter{") != 1:
            errors.append(f"Incomplete chapter {chapter}")
        for name in files:
            if not (BOOK / name).is_file():
                errors.append(f"{chapter}: missing {name}")
        folder = BOOK / "ly" / path.parent.name / path.stem
        for snippet in folder.glob("[0-9][0-9][0-9]-*.ly"):
            if str(snippet.relative_to(BOOK)) not in files:
                errors.append(f"{chapter}: omitted {snippet.name}")
    return errors


def discover():
    """Each module in scripts/checks/ defines check() -> list[str]."""
    import importlib.util
    checks = []
    for path in sorted((BOOK / "scripts" / "checks").glob("ch*.py")):
        spec = importlib.util.spec_from_file_location(path.stem, path)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        checks.append((path.stem, module.check))
    return checks


def main() -> int:
    errors, checks = check_contents(), discover()
    try:
        sizes = prepare_examples(BOOK)
    except ValueError as error:
        errors.append(str(error))
    for name, check in checks:
        errors += check()
    if errors:
        print("\n".join(errors))
        return 1
    print(f"Checked staff sizes for {len(sizes)} distinct examples including the preface")
    print("Checked 42 chapters and their LilyPond file references")
    print(f"Checked {', '.join(name for name, _ in checks)}: exercise pitches")
    return 0


if __name__ == "__main__":
    sys.exit(main())
