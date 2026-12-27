"""Build the A4 book: cover, guide, contents and the LilyPond score."""
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(ROOT), str(HERE)]
from books.shared.volume import publish  # noqa: E402
from generate import PAIRS, PATTERNS, ROMAN  # noqa: E402


def main():
    folder = ROOT / "build/vamos/viola"
    folder.mkdir(parents=True, exist_ok=True)
    subprocess.run(["lilypond", "-dno-point-and-click", "-o", folder / "body", "viola.ly"], cwd=HERE, check=True)
    text = subprocess.check_output(["pdftotext", "-layout", "body.pdf", "-"], cwd=folder, text=True)
    found = [(m[1], page) for page, content in enumerate(text.split("\f"), 1)
             if (m := re.search(r"^\s*(Pattern [IV]+|Index of Basic Patterns)\s*$", content, re.M))]
    if [title for title, _ in found] != [f"Pattern {r}" for r in ROMAN for _ in PAIRS] + ["Index of Basic Patterns"]:
        raise ValueError(f"Unexpected headings: {found}")
    pages = [page for _, page in found]
    rows = [r"\fontsize{12}{19}\selectfont"]
    for i, roman in enumerate(ROMAN):
        (low, high, _), names = PATTERNS[i], "一二三四五六七"
        rows.append(rf"\Pattern{{Pattern {roman}}}{{指型{names[i]}：{low[0]}–{low[1]}／{high[0]}–{high[1]}}}")
        rows += [rf"\LineEntry{{{a} and {b} Strings}}{{{pages[3 * i + j]}}}" for j, (a, b) in enumerate(PAIRS)]
    rows += [r"\par\bigskip", rf"\LineEntry{{\bfseries Index of Basic Patterns}}{{{pages[-1]}}}"]
    (folder / "contents.tex").write_text("\n".join(rows))
    (folder / "volume.tex").write_text((HERE / "front/volume.tex").read_text())
    publish(folder, folder.parent / "book/viola.pdf", pages, 3)


if __name__ == "__main__":
    main()
