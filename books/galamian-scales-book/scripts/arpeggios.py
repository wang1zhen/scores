"""Compile and cross-check the three-octave arpeggio chapter."""
from __future__ import annotations

import argparse
import os
import re
import subprocess
from xml.etree import ElementTree as ET
from zipfile import ZIP_DEFLATED, ZipFile

from staff_sizes import STANDARD, pattern_layout
from scales import BOOK, LETTERS, MARK, NATURAL, pitch_name, lily_pitch
from editions import (INSTRUMENTS, export_mscz, fingering_guide, marking_text,
                      portable_engraving, score_instrument, tag)

CHAPTER = "07-three-octave-arpeggios"
OUT = BOOK / "build" / "three-octave-arpeggios"
KEYS = ["g aes a bes b c des d ees e f fis", "c des d ees e f fis g aes a bes b"]
# Each pair describes the diatonic step and semitone offset above the bass.
SHAPES = {
    1: [(2, 3), (4, 7)], 2: [(2, 3), (5, 8)], 3: [(2, 4), (4, 8)],
    4: [(2, 4), (5, 9)], 5: [(2, 4), (6, 10)], 6: [(3, 5), (5, 9)],
    7: [(3, 5), (5, 8)], 8: [(3, 5), (4, 7)], 9: [(2, 4), (4, 7)],
    10: [(2, 3), (4, 6)], 11: [(1, 2), (2, 4), (4, 7)],
    12: [(2, 4), (4, 7), (6, 10)], 13: [(2, 3), (3, 6), (5, 9)],
    14: [(2, 3), (4, 6), (5, 8)],
}


def key_at(inst, k):
    return KEYS[inst != 0].split()[k]


def signature(inst, k, pattern):
    if pattern in (10, 14) and (k < 11 or inst == 2):
        return key_at(inst, (k + 1) % 12)
    return key_at(inst, k)


def written_key(inst, k, pattern):
    if k == 0 and pattern not in (10, 14):
        if inst == 0:
            return 'c'
        if inst == 1 and pattern > 10:
            return 'f'
    return signature(inst, k, pattern)


def pitches(inst, k, pattern):
    """Check spelling through modulations, including enharmonic bass changes."""
    key = signature(inst, k, pattern)
    first, _ = pitch_name(key)
    if key != key_at(inst, k):
        first = (first - 1) % 7
    bass = (43, 36, 24)[inst] + k
    octave = round((bass - NATURAL[first]) / 12)
    base = octave * 7 + first
    shape = SHAPES.get(pattern)
    if pattern == 15:
        shape = SHAPES[1 if k == 5 else 9]
    if inst and pattern == 5:
        shape = SHAPES[12]
    if inst == 1 and pattern == 10:
        optional_step = 6 if k in (3, 5, 6, 8, 9, 10) else 5
        shape = SHAPES[10] + [(optional_step, 9)]
    if inst == 2 and pattern == 10:
        shape = SHAPES[14]
    if pattern == 14 and k == 11:
        shape = [(2, 4), (4, 7), (6, 11)]
    up = [(base + 7 * octv + degree, bass + 12 * octv + interval)
          for octv in range(3) for degree, interval in [(0, 0)] + shape]
    line = up + [(base + 21, bass + 36)] + up[:0:-1]
    if k == 11 and pattern == (10 if inst == 2 else 9):
        line.append([(34, 59), (30, 52), (21, 36)][inst])
    if k == 11 and pattern == 14:
        line.append(up[0])
    return [(pos, value - 12 * (pos // 7) - NATURAL[pos % 7]) for pos, value in line]


def optional(inst, pattern, index):
    if inst != 1 or pattern not in (5, 10):
        return False
    degree = min(index, 24 - index) % 4
    return degree == (2 if pattern == 5 else 3)


# The chapter uses absolute pitches. Read only the LilyPond subset used here,
# failing on unrecognized attachments instead of silently dropping a fingering.
TOKEN = re.compile(
    r'\s+|\\bar "[|.]*"|\\break|\\once \\override NoteHead.duration-log = #0'
    r'|\\clef (?P<clef>\w+)|\\ottava #(?P<shift>\d)|(?P<paren>\\parenthesize)'
    r"|(?P<pitch>[a-g](?:is|es)*[',]*)!?(?P<length>4|1)?"
)


def parse_notes(music, expected, inst, pattern):
    pos = index = shift = 0
    clef = None
    paren = False
    bars = []
    while pos < len(music):
        match = TOKEN.match(music, pos)
        if not match:
            raise ValueError(f"Unsupported token near {music[pos:pos+50]!r}")
        pos = match.end()
        if match['clef']:
            clef = match['clef']
        elif match['shift']:
            shift = int(match['shift'])
        elif match['paren']:
            paren = True
        elif match[0].startswith(r'\bar'):
            bars.append(index)
        elif match['pitch']:
            ordinal, alter = expected[index]
            if match['pitch'] != lily_pitch(ordinal, alter):
                raise ValueError(f"Note {index+1}: expected {lily_pitch(ordinal, alter)}, found {match[0]}")
            if optional(inst, pattern, index) != paren:
                raise ValueError(f"Note {index+1}: incorrect optional note")
            if (match['length'] == '1') != (index == len(expected) - 1 and index % 2 == 0):
                raise ValueError(f"Note {index+1}: incorrect closing note")
            fingers = {}
            while mark := MARK.match(music, pos):
                side = "above" if mark[1] == "^" else "below"
                if side in fingers:
                    raise ValueError(f"Note {index+1}: repeated {side} fingering")
                fingers[side] = marking_text(mark[2])
                pos = mark.end()
            midi = (ordinal // 7 + 1) * 12 + NATURAL[ordinal % 7] + alter
            if any('0' in value for value in fingers.values()):
                if midi - (55, 48, 36)[inst] not in (0, 7, 14, 21):
                    raise ValueError(f"Note {index+1}: impossible open string")
            yield ordinal, alter, clef, shift, paren, fingers
            index += 1
            paren = False
            clef = None
    n = len(expected) // 2
    if index != len(expected) or bars != [n, 2*n] + ([index] if index % 2 else []):
        raise ValueError(f"Incorrect number of notes or bars: {index}, {bars}")


def chapter(inst, folder):
    paths = sorted((BOOK / 'ly' / folder / CHAPTER).glob('*.ly'))
    expected = [(k, t) for k in range(12) for t in range(1, 11)
                if inst == 2 or (k, t) != (11, 10)]
    expected += ([(k, 15) for k in (2, 5, 11)] if inst == 2 else
                 [(k, t) for k in range(12) for t in range(11, 15)])
    rows = []
    actual = []
    for page, path in enumerate(paths):
        entries = re.split(r'\s+% (\d+)\.(\d+)\n', path.read_text().split(r'\stemlessScales')[1].rsplit('\n  }', 1)[0])
        for i in range(1, len(entries), 3):
            k, pattern = int(entries[i])-1, int(entries[i+1])
            actual.append((k, pattern))
            head, title, music = entries[i+2].strip().split('\n', 2)
            _, clef, _, key, mode = head.split()
            if (mode == r'\minor') != (pattern == 15 and k == 5):
                raise ValueError(f"{path}: unexpected mode")
            if key != written_key(inst, k, pattern):
                raise ValueError(f"{path}: incorrect key signature")
            title = title.split('"')[1]
            try:
                attacks = list(parse_notes(music, pitches(inst, k, pattern), inst, pattern))
                half = len(attacks) // 2
                for group in [attacks[:half], attacks[half:2*half]]:
                    if not any(a[-1] for a in group):
                        raise ValueError("Missing fingering throughout a measure")
            except ValueError as error:
                raise ValueError(f"{path.name}, {title}: {error}") from error
            rows.append((page, (i - 1) // 3, title, clef, (key, mode[1:]), attacks))
    if actual != expected or len(paths) != (13 if inst == 2 else 16):
        raise ValueError(f"{folder}: check chapter order and completeness")
    print(folder, len(rows), 'arpeggios,', sum(len(r[-1]) for r in rows), 'notes')
    return paths, rows


def page_turn(group, system, name):
    """Match the book's turns before a zero-based system in a numbered file."""
    if system == 0:
        return group > 0 and (group < 12 or group % 2 == 0)
    if group == 0 or (name != 'Cello' and 8 <= group < 12):
        return system == 5
    # Pair two twelve-system files across three pages of eight.
    return name != 'Cello' and group >= 12 and system == (4 if group % 2 else 8)


def lilypond(paths, name, out):
    shared = BOOK / "ly/shared"
    style = (shared / "three-octave-arpeggios.ily").read_text().split('arpeggioLayout =', 1)[1]
    source = [r'''\version "2.24.4"
#(set-global-staff-size STAFF_SIZE)
\header {
  title = "Three-Octave Arpeggios"
  subtitle = "Galamian Scale System   ·   INSTRUMENT"
  tagline = ##f
}
\paper {
  #(set-paper-size "a4")
  indent = 0
  ragged-last = ##f
  left-margin = 10\mm
  right-margin = 10\mm
  top-margin = 9\mm
  bottom-margin = 9\mm
  system-system-spacing.padding = #1.6
  oddHeaderMarkup = \markup \unless \on-first-page \fill-line {
    \smallCaps "INSTRUMENT" \italic "Three-Octave Arpeggios" \fromproperty #'page:page-number-string
  }
  evenHeaderMarkup = \oddHeaderMarkup
}
'''.replace('INSTRUMENT', name).replace('STAFF_SIZE', str(STANDARD)), portable_engraving(), "arpeggioLayout =" + style]
    for page, path in enumerate(paths):
        if page_turn(page, 0, name):
            source.append(r'\pageBreak')
        if page == 0:
            source.append(r'\markup \bold "Groups of nine   ·   B1, B3, B9   /   R1, R3, R9"')
            source.append(r'\markup \small \wordwrap-string "' + fingering_guide(name) + '"')
            if name == 'Viola':
                source.append(r'\markup \small \wordwrap-string "Include parenthesized notes in Nos. 5 and 10 for the second fingering."')
            if name == 'Cello':
                source.append(r'\markup \small \wordwrap-string "Dominant sevenths use groups of twelve. In major and minor triads the lower fingering uses the thumb."')
        elif page == 12:
            if name == 'Cello':
                source.append(r'\markup \bold "Thumb position   ·   Alternative fingerings"')
                source.append(r'\markup \small \wordwrap-string "Apply these examples to root-position major and minor triads. Roman numerals indicate the string."')
            else:
                source.append(r'\markup \bold "Groups of twelve   ·   B1, B2, B3, B4, B6, B12   /   R1, R2, R3, R4, R6, R12"')
                source.append(r'\markup \small \wordwrap-string "Also practise with a single slur over both measures."')
        if page == 0 or (page == 12 and name != 'Cello'):
            guide = "twelve" if page else "nine-bows" if name == 'Viola' else "nine"
            example = (shared / f"arpeggios-{guide}.ly").read_text()
            layout = pattern_layout(r"\layout { }")
            source.append(r"\score {" + layout + example.split(r"\score {", 1)[1])
        music = path.read_text().split(r'\score {', 1)[1]
        systems = music.split(r'\break')
        source.append(r'\score {' + systems[0])
        for i, system in enumerate(systems[1:], 1):
            source.append((r'\pageBreak' if page_turn(page, i, name) else r'\break') + system)
    out.write_text('\n'.join(source))
    with out.with_suffix('.log').open('w') as log:
        subprocess.run(['lilypond', out.name], cwd=OUT, stdout=log, stderr=subprocess.STDOUT, check=True)


def attributes(measure, clef=None, key=None, meter=None, first=False):
    attr = tag(measure, 'attributes')
    if first:
        tag(attr, 'divisions', 24)
    if key:
        tonic, mode = key
        step, alter = pitch_name(tonic)
        signature_node = tag(attr, 'key')
        fifths = [0, 2, 4, -1, 1, 3, 5][step] + 7 * alter - 3 * (mode == 'minor')
        tag(signature_node, 'fifths', fifths)
        tag(signature_node, 'mode', mode)
    if meter:
        time = tag(attr, 'time')
        tag(time, 'beats', meter[0])
        tag(time, 'beat-type', meter[1])
    if clef:
        sign, line = {'treble': ('G', 2), 'alto': ('C', 3), 'bass': ('F', 4)}[clef]
        c = tag(attr, 'clef')
        tag(c, 'sign', sign)
        tag(c, 'line', line)


def label(measure, title):
    direction = tag(measure, 'direction', placement='above')
    tag(tag(direction, 'direction-type'), 'words', title,
        **{'font-size': '10', 'font-weight': 'bold'})


def add_pitch(note, ordinal, alter):
    pitch = tag(note, 'pitch')
    octave, step = divmod(ordinal, 7)
    tag(pitch, 'step', LETTERS[step].upper())
    if alter:
        tag(pitch, 'alter', alter)
    tag(pitch, 'octave', octave)
    return (octave+1)*12 + NATURAL[step] + alter


def primary_patterns(part, inst, twelve, notes):
    """Use a single pitch for the bowing examples at the head of each series."""
    patterns = ([(3, 4, 12, 6), (4, 4, 12, 8), (6, 8, 12, 6)] if twelve else
                [(9, 8, 9, 12), (6, 8, 18, 4)])
    for j, (beats, unit, count, duration) in enumerate(patterns):
        bar = tag(part, 'measure', number=str(len(part)+1))
        if twelve and not j:
            tag(bar, 'print', **{'new-page': 'yes'})
        attributes(bar, None if j or twelve else ['treble', 'alto', 'bass'][inst],
                   None if j else ('c', 'major'), (beats, unit), first=len(part) == 1)
        if not j:
            label(bar, 'Groups of twelve   ·   B / R  1, 2, 3, 4, 6, 12' if twelve else
                  'Groups of nine   ·   B / R  1, 3, 9')
        for i in range(count):
            note = tag(bar, 'note')
            midi = add_pitch(note, (34, 28, 22)[inst], 0)
            notes.append((midi, {}))
            tag(note, 'duration', duration)
            tag(note, 'type', 'eighth' if duration >= 8 else '16th')
            if j == 1:
                mod = tag(note, 'time-modification')
                tag(mod, 'actual-notes', 3)
                tag(mod, 'normal-notes', 2)
            marks = tag(note, 'notations')
            if i in (0, count-1):
                tag(marks, 'slur', type='start' if not i else 'stop', number='1')
            if j == 1 and i % 3 != 1:
                tag(marks, 'tuplet', type='start' if i % 3 == 0 else 'stop')
            if inst == 1 and not j and not twelve:
                tag(tag(marks, 'technical'), 'up-bow' if i % 2 else 'down-bow')
        tag(tag(bar, 'barline', location='right'), 'bar-style', 'light-light')


def musescore(rows, inst, name, program, dest):
    work = OUT / 'work' / name
    work.mkdir(parents=True, exist_ok=True)
    xml = work / (dest.name + '.musicxml')
    root = ET.Element('score-partwise', version='4.0')
    tag(tag(root, 'work'), 'work-title', 'Three-Octave Arpeggios')
    instrument = tag(tag(root, 'part-list'), 'score-part', id='P1')
    tag(instrument, 'part-name', name)
    score_instrument(instrument, name)
    tag(tag(instrument, 'midi-instrument', id='P1-I1'), 'midi-program', program)
    part = tag(root, 'part', id='P1')
    notes = []
    pattern_ranges = []
    last_key = last_meter = None
    for page, system, title, home, key, attacks in rows:
        guide = system == 0 and (page == 0 or (page == 12 and inst != 2))
        if guide:
            start = len(part)
            primary_patterns(part, inst, page == 12, notes)
            pattern_ranges.append((start, len(part)))
            last_key, last_meter = ('c', 'major'), None
        n = len(attacks)//2
        ottava = 0
        for index, (ordinal, alter, clef, shift, paren, fingers) in enumerate(attacks):
            closing = index == 2*n
            if index % n == 0:
                bar = tag(part, 'measure', number=str(len(part)+1))
                if not index:
                    turn = page_turn(page, system, name) and not guide
                    tag(bar, 'print', **{'new-page' if turn else 'new-system': 'yes'})
                meter = 1 if closing else n
                if last_key != key or meter != last_meter:
                    attributes(bar, key=key if key != last_key else None,
                               meter=(meter, 1 if closing else 4) if meter != last_meter else None)
                    last_key, last_meter = key, meter
            if not index:
                if page == 12 and inst == 2:
                    title = 'Thumb position   ·   ' + title
                label(bar, title)
            if clef:
                attributes(bar, clef=clef)
            if shift != ottava:
                ottava = shift
                direction = tag(bar, 'direction', placement='above')
                tag(tag(direction, 'direction-type'), 'octave-shift',
                    type='down' if shift else 'stop', size='8')
            note = tag(bar, 'note')
            midi = add_pitch(note, ordinal, alter)
            tag(note, 'duration', 96 if closing else 24)
            tag(note, 'type', 'whole' if closing else 'quarter')
            tag(note, 'stem', 'none')
            if paren:
                tag(note, 'notehead', 'normal', parentheses='yes')
            notes.append((midi-12*shift, fingers))
        tag(tag(bar, 'barline', location='right'), 'bar-style',
            'light-heavy' if len(attacks) % 2 else 'light-light')
    ET.ElementTree(root).write(xml, encoding='utf-8', xml_declaration=True)
    export_mscz(xml, dest, notes, name, pattern_ranges=pattern_ranges)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--instrument', choices=INSTRUMENTS)
    parser.add_argument('--format', choices=['check', 'ly', 'mscz', 'both'], default='both')
    args = parser.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    os.environ.update(TMPDIR=str(OUT), XDG_CACHE_HOME=str(OUT / "work/cache"))
    for inst, (folder, program) in enumerate(INSTRUMENTS.items()):
        if args.instrument and folder != args.instrument:
            continue
        paths, rows = chapter(inst, folder)
        dest = OUT / (folder + '-three-octave-arpeggios')
        name = folder[3:].title()
        if args.format in ('ly', 'both'):
            lilypond(paths, name, dest.with_suffix('.ly'))
        if args.format in ('mscz', 'both'):
            musescore(rows, inst, name, program, dest)
    if args.format == 'both' and not args.instrument:
        with ZipFile(OUT / 'Three-Octave-Arpeggios.zip', 'w', ZIP_DEFLATED) as bundle:
            for folder in INSTRUMENTS:
                for ext in ('ly', 'mscz', 'pdf'):
                    filename = f'{folder}-three-octave-arpeggios.{ext}'
                    bundle.write(OUT / filename, filename)


if __name__ == '__main__':
    main()
