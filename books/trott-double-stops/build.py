"""Build the A4 violin and viola books: cover, contents and the LilyPond score."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))
from books.shared.volume import SHARED, headings, publish  # noqa: E402
BOOKS = (("Book One", range(1, 31)), ("Book Two", range(1, 29)))


def build(instrument):
    folder = ROOT / "build/trott" / instrument
    folder.mkdir(parents=True, exist_ok=True)
    subprocess.run(["lilypond", "-dno-point-and-click", "-o", folder / "body", f"{instrument}.ly"], cwd=HERE, check=True)
    starts = [(int(word), page) for page, center, height, word in headings(folder)
              if 14 < height < 17 and abs(center - (306 if page % 2 else 289)) < 1 and word.isdecimal()]
    if [n for n, _ in starts] != [n for _, numbers in BOOKS for n in numbers]:
        raise ValueError(f"Unexpected score headings: {starts}")
    pages = [page for _, page in starts]
    count = int(re.search(r"Pages:\s+(\d+)", subprocess.check_output(["pdfinfo", "body.pdf"], cwd=folder, text=True))[1])
    if split := set(range(1, count + 1)) - set(pages):
        raise ValueError(f"A study runs over to pages {split}; adjust OPENERS in generate.py")

    rows, left = [], iter(pages)
    for volume, (title, numbers) in enumerate(BOOKS, 1):
        rows += [r"\begin{minipage}[t]{.46\linewidth}\fontsize{12}{20.5}\selectfont", rf"\Suite{{{title}}}{{}}"]
        for number in numbers:
            source = (HERE / "ly" / instrument / f"{volume}{number:02}.ily").read_text()
            tempo = re.search(r'\\tempo "([^"]+)"', source)
            rows.append(rf"\LineEntry{{{number}}}{{{tempo[1] if tempo else ''}}}{{{next(left)}}}")
        rows.append(r"\end{minipage}\hfill%")
    (folder / "contents.tex").write_text("\n".join(rows))
    arrangement = r"\ViolaEdition" if instrument == "viola" else r"\let\Arrangement\empty\newcommand{\ChineseEdition}{}"
    suffix = r"\space\Arrangement" if instrument == "viola" else ""
    (folder / "titles.tex").write_text(rf"""\newcommand{{\BookComposer}}{{Josephine Trott}}
{arrangement}
\newcommand{{\ChineseBookTitle}}{{特罗特旋律双音练习曲}}
\newcommand{{\EnglishBookTitle}}{{Melodious\\Double-Stops\\for Violin}}
\newcommand{{\ScoreName}}{{练习曲}}
\hypersetup{{pdfauthor={{Josephine Trott}},pdftitle={{Melodious Double-Stops for Violin{suffix}}}}}
""")
    (folder / "volume.tex").write_text((SHARED / "contents.tex").read_text())
    publish(folder, folder.parent / f"book/{instrument}.pdf", pages, 2)


if __name__ == "__main__":
    with ThreadPoolExecutor(2) as pool:
        list(pool.map(build, ("violin", "viola")))
