"""Build both local study editions, keeping the music's own page numbers."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))
from front.bowings import bows, changes
from books.shared.volume import numbered_pages, publish
from scripts.common.solo_export import FIFTHS, blocks

OUT = ROOT / 'build/kreutzer'
FRONT = HERE / 'front'
VIOLA = {13: 14, 14: 13, 17: 18, 18: 19, 19: 17, 24: 25, 25: 24}


def pitch(h):
    return h.step + ('es', 'is')[h.alter > 0] * abs(h.alter) + "'"*(h.octave-3) + ','*(3-h.octave)


def opening(instrument, number):
    path = HERE / 'ly' / instrument / f'{number:02}.ily'
    reader = blocks(path)[f'{instrument}-{number:02}'][0]
    bar = reader.bars[0]
    key = next(k for k, v in FIFTHS.items() if v == bar.key)
    music = [r'\key', key, r'\major', r'\time', bar.time[0]]
    if instrument == 'viola':
        music.insert(0, r'\numericTimeSignature')
    # Show the leading voice through one short motif. Include the downbeat after a pickup.
    for b in reader.bars[:2 if bar.pickup or len(bar.notes) < 3 else 1]:
        if b != bar:
            music.append(r'\bar "|"')
        for i, n in enumerate(b.notes):
            if i >= (5 if bar.pickup or number == 15 else 8) and (not n.ratio or n.tuplet_start):
                break
            if n.tuplet_start:
                music.append(r'\tuplet %d/%d {' % n.ratio)
            heads = ' '.join(map(pitch, n.heads))
            event = (f'<{heads}>' if len(n.heads) > 1 else heads) + str(n.number) + '.'*n.dots
            if n.has(r'\trill'):
                event += r'^\trill'
            music.append(event if not n.grace else r'\grace { ' + event + ' }')
            if n.tuplet_stop:
                music.append('}')
    return ' '.join(music).replace(' } '+r'\grace { ', ' ')


def snippet(name, width, music, viola, pattern=False):
    clef = 'alto' if viola else 'treble'
    size = 'pattern' if pattern else 'standard'
    return rf'''\book {{
  \bookOutputSuffix "{name}"
  \score {{
    \new Staff {{ \clef {clef} {music} }}
    \layout {{
      #(layout-set-staff-size solo-{size}-size)
      line-width = {width}\mm
      ragged-right = ##f
      \context {{ \Score \omit BarNumber }}
    }}
  }}
}}'''


def graphics(instrument, folder):
    viola = instrument == 'viola'
    parts = [r'''\version "2.24.4"
\include "solo.ily"
\header { tagline = ##f }
\paper { scoreTitleMarkup = ##f bookTitleMarkup = ##f oddFooterMarkup = ##f evenFooterMarkup = ##f }
''']
    for i in range(1, 43):
        parts.append(snippet(f'index{i}', 66, opening(instrument, i), viola))
    rows = (FRONT / 'examples.txt').read_text().splitlines()
    rows.extend(f'{name} 165 bow {music}' for name, music in [*bows(), *changes()])
    for line in rows:
        if not line or line.startswith('%'):
            continue
        name, width, kind, music = line.split(maxsplit=3)
        if viola:
            # No. 36 is in A minor in this edition, not the expected D major.
            if name == 'double':
                music = r'''\omit Staff.TimeSignature \key a \minor e'4\downbow d'(\upbow <c' e'>2) \bar "|" b4\downbow( <a e'>2) \afterGrace b4_( { \hideNotes b16) \unHideNotes } \bar "||"'''
            else:
                music = r'\transpose c f, { ' + music + ' }'
        parts.append(snippet(name, width, r'\cadenzaOn ' + music, viola, kind == 'bow'))
    (folder/'music.ly').write_text('\n'.join(parts))
    subprocess.run(['lilypond', '-I', HERE.parent/'shared', '-dcrop', '-dno-point-and-click',
                    'music.ly'], cwd=folder, check=True)


def assemble(instrument, folder):
    viola = instrument == 'viola'
    start = numbered_pages(folder, 42)
    text = [r'\newif\ifalto', r'\altotrue' if viola else r'\altofalse']
    tips = (FRONT/'tips.txt').read_text().strip().split('\n\n')
    if len(tips) != 42:
        raise ValueError('Expected 42 practice notes')
    order = sorted(range(1, 43), key=lambda i: VIOLA.get(i, i) if viola else i)
    for i, original in enumerate(order, 1):
        title, body = tips[original-1].split('|', 1)
        if i in (15, 20, 31):
            text.append(r'\clearpage')
        text.append(rf'\Tip{{{i}}}{{{title}}}{body}\par')
    (folder/'tips.tex').write_text('\n'.join(text[2:]))
    entries = []
    for first, middle, end in [(1, 12, 22), (22, 33, 43)]:
        entries.append(r'\ContentsPage')
        for a, b in [(first, middle), (middle, end)]:
            entries.append(r'\begin{minipage}[t]{.483\linewidth}')
            for i in range(a, b):
                entries.append(rf'\Entry{{{i}}}{{{start[i]}}}')
            entries.append(r'\end{minipage}\hfill%')
        entries.append(r'\clearpage')
    (folder/'contents.tex').write_text('\n'.join(entries))
    (folder/'volume.tex').write_text('\n'.join(text[:2]) + '\n' + (FRONT/'volume.tex').read_text())
    publish(folder, OUT/'book'/f'kreutzer-{instrument}.pdf', start.values(), 12)


def build(instrument):
    folder = OUT/instrument
    folder.mkdir(parents=True, exist_ok=True)
    subprocess.run(['lilypond', '-dno-point-and-click', '-o', folder/'body', instrument+'.ly'],
                   cwd=HERE, check=True)
    graphics(instrument, folder)
    assemble(instrument, folder)


if __name__ == '__main__':
    with ThreadPoolExecutor(2) as pool:
        list(pool.map(build, ('violin', 'viola')))
