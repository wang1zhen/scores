# Galamian Scales

An ElegantBook/LilyPond edition of Galamian scale and arpeggio exercises for
violin, viola, and cello. The front matter includes Ivan Galamian and Frederick
Neumann's original English preface with its bowing and rhythm examples.

All three instrumental parts follow the 14 chapters of Part I of the violin
original. The complete book contains the Preface and 42 chapters. The viola
and cello parts retain their own exercises, fingerings and ranges. See the
[source comparison](source/comparison.md) and [editorial notes](source/corrections.md)
for source differences, corrections and uncertain readings.

The completed three-octave scales use the scale-degree form
`132123456712 | 345671234567 | 176543217654 | 321765432132`, without an
additional final tonic.

## Fingering conventions

Use this layout throughout this book, including examples, standalone LilyPond
scores and MuseScore files. The same rules apply to all three instruments.

| Fingering | Position | Example on the same note |
| --- | --- | --- |
| First | Above the staff | 1 |
| Second | First row below the staff | 2 |
| Third, where printed | Second row below the staff | <u>3</u> |

Read one row throughout a passage. Parentheses around a finger number give
an alternative in that row. Underline each third-row number individually,
including parenthesized alternatives. Keep all three rows at the same type
size. Repeat a shared number in each applicable row. Leave an unmarked
position blank, even when only the third row has a number.

In the viola source, some parentheses only separate the third fingering
from the second. Omit these grouping marks once the two rows are separate.
Preserve genuine alternate fingers in parentheses and keep optional
noteheads distinct from fingering marks.

In the numbered snippets, write `c^1_2` for two rows and
`c^1_\markup \fingerRows "2" "3"` for three. The two quoted strings are the
lower rows. Use `c^1_\markup \fingerRows "" "3"` to leave the second row
empty. Separate string cues and a circled R from the number with a space,
as in `\fingerRows "2 G" "2 C"`. The shared markup and the MuseScore
exporter apply the underlining. Keep the printed string and position cues
with the fingering they describe.

Center each primary digit on its notehead. In a lower row, put the digit
first so that a following string or position cue does not shift it. When
one pair of parentheses spans two notes, use `\groupFinger "(4"` and
`\groupFinger "2)"` inside the respective markups to keep both numbers
centered.

## Three-octave studies

Each instrument has an acceleration exercise and 36 scales covering all twelve
tonics in major, melodic minor and harmonic minor. The printed fingerings
mark changes and alternatives. Unmarked notes are left open as in the sources.
The violin acceleration starts with eighth notes and has five passes.
Viola and cello add quarter notes and quarter-note triplets. The viola
numbers the slow warm-up and the regular quarter-note pass separately.

| Instrument | PDF pages in source | Additional material |
| --- | --- | --- |
| Violin | 9–17 | G major starting on G4 |
| Viola | 36–44 | Third fingering in a separate underlined row |
| Cello | 17–25 | Duport's two systems for C major and F-sharp melodic minor |

Letters name strings, and a circled R means to stay in position. For cello,
Roman numerals identify strings. The second harmonic minor fingerings avoid
wide stretches.

Run `make editions` here to create `build/three-octave/Three-Octave-Studies.zip`
and the individual standalone `.ly`, `.pdf` and `.mscz` files for each instrument.
Edit the numbered LilyPond snippets in `ly/` and rebuild to keep both editions
in sync. The exporter uses the chapter's fixed acceleration rhythms and reads
fingerings, clefs and octave lines from the snippets. It applies native
MuseScore fingerings after MusicXML import, then reopens each score to
verify pitch spelling, octave, fingering text and placement, slur endpoints,
bow directions and tuplet boundaries.

## Three-octave arpeggios

Run `make arpeggios` to write individual LilyPond, PDF and MuseScore files and
`build/three-octave-arpeggios/Three-Octave-Arpeggios.zip`. Edit the numbered
LilyPond sources in each instrument’s `07-three-octave-arpeggios/` folder.
A file can span multiple pages. Comments such as `% 2.5` identify the second bass
pitch and the fifth pattern. Patterns 11–14 form the twelve-note series.
Pattern 15 contains the three additional cello examples.

| Instrument | PDF pages in source | Contents |
| --- | --- | --- |
| Violin | 34–48 | 119 arpeggios in the first series and 48 in the second |
| Viola | 45–58 | Same order a fifth lower, with optional notes and a third fingering |
| Cello | 32–44 | 120 arpeggios including the seventh chords and 3 thumb-position studies |

In the viola part, for Nos. 5 and 10 of the first
series, parentheses around noteheads mark optional notes. Include these
notes for the second fingering and omit them for the first. The cello uses
the second major and minor fingerings for thumb position. Roman numerals name strings.

The edition keeps each ascent and descent together on one line. It retains the printed
shifts, alternatives and string cues, with grouped alternatives written
against individual notes. The rhythm models are shown on a single line
in LilyPond and on a repeated staff pitch in MuseScore. Handwritten
annotations are excluded. The closing whole notes belong to the series,
so there is no extra bass note after every arpeggio.

`make check` validates the chapter order, pitch spelling, three-octave
ranges, measure boundaries, optional notes and open-string pitches.
MuseScore export also checks the instrument and reads the saved file
back through MusicXML to compare pitches and fingering placements.

## Requirements

- The sources target LilyPond 2.24.4; local builds are also verified with 2.26.0.
- LuaLaTeX and `latexmk` for the complete book.
- MuseScore Studio 4 (`mscore` or `musescore`) for `make editions` and `make arpeggios`, tested with 4.7.8.

`elegantbook.cls` is vendored from ElegantBook 4.7, so no system-wide
ElegantBook installation is required. Its LPPL license is preserved as
`LICENSE.elegantbook`.

## Build

For a local uv environment, run these commands from this directory.
The build itself needs only the standard library.

```sh
mkdir -p build/tmp
export TMPDIR="$PWD/build/tmp" UV_CACHE_DIR="$PWD/build/uv"
uv venv --python python3 build/venv
export VIRTUAL_ENV="$PWD/build/venv"
export PYTHON="uv run --no-project --offline python"
```

```sh
make check book
make snippet SOURCE=ly/01-violin/03-three-octave-scales/004-g-major-scale.ly
make chapter SOURCE=lytex/01-violin/03-three-octave-scales.lytex
```

`make book` writes the combined `galamian-scales.pdf` and the three volumes
`galamian-scales-violin.pdf`, `galamian-scales-viola.pdf` and
`galamian-scales-cello.pdf` to `build/book/`. Use `make volumes` for just
the instrument PDFs. One LilyPond pass supplies all four editions.
Each volume has its own colour cover, monochrome title page, preface, contents and
14 chapters. The contents replace the instrument divider on page 1 so
that the exercises retain the same facing pages as the full book.

The build scripts use Python 3's standard library. They ignore personal
`latexmk` configuration, record native tool versions, and keep caches and
intermediates under `build/`. TeX searches the build directory before the
source directory, without recursively searching old builds. A geometry-probe
wrapper adds an invisible page to LilyPond's generated inspection document:
LuaTeX 1.24 otherwise reports an error for that empty document. The book
itself is unchanged by the wrapper.
Snippet and chapter output directories preserve the instrument/source hierarchy
to avoid collisions between identically named examples. Bibliography commands
are skipped when the authored sources contain no bibliography or citations.

`make check` checks chapter order, LilyPond file references and third-row
notation throughout the book. It checks the 111 Chapter 3 examples against
the 48-note pattern and the 457 Chapter 7 arpeggios against their chord
patterns. The other chapters have individual checks in `scripts/checks/`.
For example, Chapter 14 checks the repeating intervals, turns and closing
chords of all 177 exercises. Fingering choices and enharmonic spellings
still need visual review against the scans.

To generate a pitch-only draft without overwriting existing music:

```sh
make generate-scale TONIC=cis OCTAVE=3 MODE=melodic-minor CLEF=alto \
  OUTPUT=build/drafts/cis-melodic-minor.ly
```

Clef changes, fingering, shifting and bowing remain instrument-specific
editorial work.

## Print layout

Print the complete PDF at actual size on A4, duplex with long-edge binding.
The colour cover and monochrome title page each have a blank reverse.
For a separately printed cover, start the interior at PDF page 3.
The contents, preface and instrument divisions start on right-hand pages.
Chapters may start on either side. The inner margin is 17 mm and the outer margin is 11 mm.
The geometry probe supplies the 182 mm text width to full-width examples.

- `lytex/shared/book-layout.tex` sets margins, running heads and outside folios.
- `lytex/shared/typography.tex` styles chapter, section and scale headings.
- `lytex/shared/music-layout.tex` controls system and exercise spacing.
  Use `\PairedSystems` for multi-line scales, `\IndependentSystems` for
  separate exercises and `\GroupedSystems` for groups separated by larger gaps.
  End each planned page with `\MusicPageBreak` inside the chapter group.
  An unexpected extra page raises a build error with the starting page number.
- `ly/shared/fingerings.ily` sets the minimum clearance for digits and
  custom fingerings. LilyPond can move them farther out around ledger lines.
- `lytex/00-frontmatter/cover.tex` draws both covers from one vector design.

### Staff sizes

Use the named sizes in `scripts/staff_sizes.py` for the preface, all 42
chapters, snippet previews and standalone editions. MuseScore exports use
the corresponding staff heights.

| LilyPond option | Size | Material |
| --- | ---: | --- |
| `staffsize=standard` | 20 | Standard examples, including short fingering illustrations |
| `staffsize=compact` | 20 | Dense exercises |
| `staffsize=pattern` | 18 | Bowing and rhythm examples, including the acceleration exercise |

Omit `line-width` for full-width music. Adjust spacing and page turns when
a group no longer fits. Use `\TurnAfterSystem{n}{heading}` in a local group
to turn after the nth system of a multi-exercise snippet.
`make check` validates the named sizes and detects conflicting sizes for the
same file. The build resolves those names before running lilypond-book and
keeps generated inputs in the target's `build/` directory.

## PDF releases

This book is maintained as a directory in `wang1zhen/scores`. The previous
standalone repository is no longer the upstream. Its release workflow lives in
the parent repository's `.github/workflows/` directory.

Each branch or tag push starts a separate build. The workflow can also
be run manually from the Actions tab. After all checks and builds pass,
GitHub Actions publishes a new [release](https://github.com/wang1zhen/scores/releases)
with the full book and all three volumes, alongside the other scores.
[Download the latest full book](https://github.com/wang1zhen/scores/releases/latest/download/Galamian-Scales.pdf).

## Sources

The reference PDFs in [source/](source/) follow the same instrument numbering
as the LilyPond snippets and book chapters.

| Reference PDF | LilyPond | Chapters |
| --- | --- | --- |
| [Violin](source/01-violin.pdf) | [01-violin](ly/01-violin/) | [01-violin](lytex/01-violin/) |
| [Viola](source/02-viola.pdf) | [02-viola](ly/02-viola/) | [02-viola](lytex/02-viola/) |
| [Cello](source/03-cello.pdf) | [03-cello](ly/03-cello/) | [03-cello](lytex/03-cello/) |

The viola (Karen Olson) and cello (Hans Jørgen Jensen) adaptations arrange
the material differently. Each chapter draws on the corresponding pages of
each source; the numbers below are PDF pages, not printed page numbers.

| Chapter | Violin | Viola | Cello |
| --- | --- | --- | --- |
| 1 Scales in One Position | 5 | 68 | 74–75 |
| 2 Scales on One String | 6–8 | 82–84 | 91–93 |
| 3 Three-Octave Scales | 9–17 | 36–44 | 17–25 |
| 4 Scales of Varied Length | 18–20 | 95–97 | 104–106 |
| 5 Four-Octave Scales | 21–23 | 59–61 | 45–54 |
| 6 Arpeggios in One Position | 24–33 | 72–81 | 82–90 |
| 7 Three-Octave Arpeggios | 34–48 | 45–58 | 32–44 |
| 8 Four-Octave Arpeggios | 49–53 | 62–66 | 61–73 |
| 9 Arpeggios on One String | 54–58 | 90–94 | 98–103 |
| 10 Broken Thirds | 59–60 | 12–19, 70, 86 | 10–14, 26–31, 80, 94 |
| 11 Broken Fourths, Fifths and Sixths | 61–64 | 71, 87–89 | 81, 95–97 |
| 12 The Chromatic Scale | 65–66 | 67, 69, 85 | 55–60, 76–79 |
| 13 The Whole-Tone Scale | 67–69 | 98–100 | 107–109 |
| 14 Non-Traditional Scales and Arpeggios | 70–79 | 101–110 | 110–120 |

The violin PDF also contains Part II, the bowing and rhythm patterns
(pages 81–120), and Volume Two, *Double and Multiple Stops* (pages 121–168).
The viola two-octave studies (7–11), double stops (20–35) and summary
pages (111–114), and the cello two-octave studies (7–9, 15–16), have no
counterpart in Part I and fall outside this edition.

## Source gaps and editorial decisions

### Viola, Chapter 5 — D harmonic minor

On PDF page 61, first system, the ascending C♯7 immediately before D7
has a printed 1 above it. This edition corrects it to 3. The alternative
fingering (3 2) applies only to the preceding A6 and B♭6.

### Violin, Chapter 6 — Final F♯ major seventh arpeggio

On PDF page 33, system 10, measure 2, the printed ascent outlines F♯ major
seventh, but the descent uses an added-second pattern. This edition keeps
the major seventh chord in both directions, following the corresponding
B major seventh arpeggio in the viola edition (PDF page 81).

### Viola, Chapter 6 — F dominant and diminished sevenths

On PDF page 80, systems 7–8 repeat the E group's upper fingerings
even where the open strings no longer match. Following the violin C group
(PDF page 32), this edition omits 4 and 0 on notes 2 and 4 of F7 and
4 2 0 on the last three notes of F diminished seventh. It adds 4 3 above
notes 11–12 (B4 and A♭4) of the latter. The lower fingerings are unchanged.
For now, the F diminished seventh retains the viola source's upper 1 and 2
on notes 7–8 and lower 1 on note 10.

### Viola, Chapter 7 — Three-Octave Arpeggios

The viola scan jumps from printed page 49 to 52 between PDF pages 55 and 56.
The missing pages 50–51 cover 18 arpeggios in the twelve-note series, from
the fourth pattern in C through the first in F (source labels `1.14`–`6.11`).
This edition uses the violin version transposed down a perfect fifth, with
string names adjusted for viola. The original viola fingerings and shifts
could not be verified. This passage appears without a note in the book.

### Viola, Chapter 8 — D major four-octave arpeggio

On PDF page 63, system 5, this edition raises notes 11–15 by one octave
to F♯6–A6–D7–A6–F♯6. The arpeggio now spans D3 to D7. The printed
fingerings are unchanged.

### Viola, Chapter 8 — C dominant seventh

On PDF page 64, system 7, this edition adds a one-flat key signature so
every B is B♭. The resulting C–E–G–B♭ follows the chapter’s chord sequence
and corresponds to G–B–D–F in the violin version (PDF page 51, system 7).

### Viola, Chapter 9 — C minor on one string

On PDF page 90, system 1, measure 2, this edition changes the lower
fingering on the fifth note (E♭4) from 3 to 2. Notes 4–7 now use 1 2 3 4,
as in the violin G minor arpeggio on PDF page 54.

### Viola, Chapter 9 — D augmented on one string

On PDF page 90, system 6, measure 2, this edition lowers B3 and B4 to
B♭3 and B♭4 in both directions. The resulting D–F♯–B♭ matches the
augmented triad in the violin version (A–C♯–F, PDF page 54, system 6).

### Viola, Chapter 9 — Final notes of two seventh arpeggios

On PDF page 93, this edition changes the last descending note of the D
diminished seventh from F♯3 to F3 and that of the F dominant seventh
from E3 to E♭3. Both now match the ascent and the upper octave.

### Cello, Chapter 9 — D♯ diminished seventh

On PDF page 102, system 2, measure 2, the edition retains the printed
fingering for C3 in both directions, 3 ascending and 4 descending.

### Viola, Chapter 10 — Ascending melodic minor in broken thirds

In measure 2, note 3, this edition repeats the accidental on the raised
sixth degree from the end of measure 1. It adds a natural to G4 in B♭
melodic minor (PDF page 15) and a sharp to G4 in B melodic minor
(PDF page 19).

### Viola, Chapter 10 — Two-octave cuts in broken thirds

All 17 three-octave studies on PDF pages 12–19 use the same cut in this
edition. For the two-octave version, skip notes 29–50 and resume at note 51.
This leaves 58 notes. In E major and C♯ melodic minor, the parenthesized
4 for the shorter version appears on the first note after the cut.

In F major (PDF page 12), this edition moves `Vi-` from note 26 to note 29
and keeps `-de` on note 51.

### Viola, Chapter 11 — Creeping fingering

The footnote on PDF page 87 names two pitches an octave above the examples.
In example b), the first finger contracts to B3 (b). In example c), the
third finger extends to A4 (a′). The text now matches the notation.

### Viola, Chapter 12 — Chromatic scale in first position

On PDF page 69, system 2, the lower fingering on the first descending
C5 changes from 1 to 3. The resulting sequence 3 2 1 0 on the A string
matches the violin fingering on PDF page 65.

### Viola, Chapter 14 — Scale 6

On PDF page 102, the alternate version raises the third note of each
four-note group by a semitone. Above the seventh ascending note (B♭)
and its descending counterpart, this edition replaces the printed sharps
with naturals. The resulting B♮ corresponds to F♯ in the violin version
on PDF page 71.

### Viola, Chapter 14 — Twelve-note arpeggios 28–31

On PDF page 109, this edition raises 11 notes by an octave in the first
measure of each affected exercise. These are notes 11–12 in No. 28 and
notes 10–12 in Nos. 29–31. The ascent follows the violin version on PDF
page 78, and the last two notes repeat at the same pitches across the barline.

## Source file layout

- `ly/00-frontmatter/`: Preface snippets, numbered by first appearance.
- `ly/01-violin/`, `ly/02-viola/`, `ly/03-cello/`: instrument snippets,
  grouped and numbered by chapter.
- `ly/shared/`: shared engraving defaults used by Preface and instrument chapters.
- `lytex/`: Preface and instrument chapter sources, ordered by part and chapter.
- `galamian-scales.lytex`: the ElegantBook/LilyPond-book entry point and
  document-wide configuration.
