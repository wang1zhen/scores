"""Build local A4 solo books with links to the printed score pages."""
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
SHARED = ROOT / 'books/shared'


def headings(folder):
    xml = subprocess.check_output(['pdftotext', '-bbox', 'body.pdf', '-'], cwd=folder, text=True)
    words = r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]+)</word>'
    for page, content in enumerate(xml.split('<page ')[1:], 1):
        # Poppler may emit headings from the same page in stream order.
        for x, y, right, bottom, word in sorted(re.findall(words, content), key=lambda row: float(row[1])):
            yield page, (float(x)+float(right))/2, float(bottom)-float(y), word


def numbered_pages(folder, count):
    # Use the score number, including any bowing variations before the etude.
    starts = [(int(word), page) for page, center, height, word in headings(folder)
              if 14 < height < 17 and abs(center-(306 if page % 2 else 289)) < 1
              and word.isascii() and word.isdecimal()]
    if [n for n, _ in starts] != list(range(1, count+1)):
        raise ValueError(f'Unexpected score headings in {folder}: {starts}')
    return dict(starts)


def publish(folder, dest, starts, front):
    for _ in range(2):
        subprocess.run(['xelatex', '-halt-on-error', '-interaction=batchmode', 'volume.tex'],
                       cwd=folder, check=True)
    log = (folder/'volume.log').read_text()
    if re.search(r'Overfull|Missing character', log):
        raise ValueError(f'Check the layout in {folder}/volume.log')
    destinations = subprocess.check_output(['pdfinfo', '-dests', 'volume.pdf'], cwd=folder, text=True)
    linked = {int(b): int(a) for a, b in re.findall(r'(\d+) \[ Fit +\] "body\.(\d+)"', destinations)}
    if not all(linked.get(n) == front+n for n in starts):
        raise ValueError(f'Check front matter pagination and links in {folder}')
    dest.parent.mkdir(exist_ok=True)
    (folder/'volume.pdf').replace(dest)
    print(dest)


def bach(folder, source):
    names = re.findall(r'movement = "[^"]*?\(([^)]+)\)"', source.read_text())
    openings = {name.split()[0] for name in names}
    rows = [(word, page) for page, center, height, word in headings(folder)
            if word in openings and center < 250 and 11 < height < 14]
    if len(names) != 42 or [w for w, _ in rows] != [n.split()[0] for n in names]:
        raise ValueError(f'Unexpected movement headings: {rows}')
    entries = []
    for col in range(2):
        entries.append(r'\begin{minipage}[t]{.46\linewidth}\fontsize{12}{22}\selectfont')
        for suite in range(3*col, 3*col+3):
            roman = ('I','II','III','IV','V','VI')[suite]
            entries.append(rf'\Suite{{Suite {roman}}}{{BWV {1007+suite}}}')
            for i in range(7*suite, 7*suite+7):
                entries.append(rf'\LineEntry{{}}{{{names[i]}}}{{{rows[i][1]}}}')
        entries.append(r'\end{minipage}\hfill%')
    return entries, [p for _, p in rows]


def paganini(folder, source):
    pages = numbered_pages(folder, 24)
    entries = [r'\fontsize{13}{28}\selectfont']
    for number, page in pages.items():
        path = source.parent/'ly/viola'/f'{number:02}.ily'
        tonic, mode = re.search(r'\\key (\w+) \\(major|minor)', path.read_text()).groups()
        key = tonic.capitalize().replace('es', '-flat').replace('is', '-sharp')
        entries.append(rf'\LineEntry{{{number}}}{{{key} {mode}}}{{{page}}}')
    return entries, pages.values()


def build(book):
    name, index, composer, english, chinese, label = {
        'bach': ('bach-cello-suites', bach, 'Johann Sebastian Bach',
                 r'Six Suites\\BWV 1007–1012\\for Violoncello Solo',
                 '巴赫六首无伴奏组曲', '组曲'),
        'paganini': ('paganini-caprices', paganini, 'Niccolò Paganini',
                     r'24 Caprices\\for Violin Solo, Op. 1', '帕格尼尼二十四首随想曲', '随想曲'),
    }[book]
    source = ROOT/'books'/name/'viola.ly'
    folder = ROOT/'build'/book/'viola'
    folder.mkdir(parents=True, exist_ok=True)
    subprocess.run(['lilypond', '-dno-point-and-click', '-o', folder/'body', source.name],
                   cwd=source.parent, check=True)
    entries, pages = index(folder, source)
    title = english.replace(r'\\', ' ')
    (folder/'titles.tex').write_text(rf'''\newcommand{{\BookComposer}}{{{composer}}}
\ViolaEdition
\newcommand{{\ChineseBookTitle}}{{{chinese}}}
\newcommand{{\EnglishBookTitle}}{{{english}}}
\newcommand{{\ScoreName}}{{{label}}}
\hypersetup{{pdfauthor={{{composer}}},pdftitle={{{title}\space\Arrangement}}}}
''')
    (folder/'contents.tex').write_text('\n'.join(entries))
    (folder/'volume.tex').write_text((SHARED/'contents.tex').read_text())
    publish(folder, folder.parent/'book/viola.pdf', pages, 2)


if __name__ == '__main__':
    build(sys.argv[1])
