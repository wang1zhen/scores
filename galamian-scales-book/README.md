# Galamian Scales

An ElegantBook/LilyPond edition of Galamian scale and arpeggio exercises for
violin, viola, and cello. The front matter includes Ivan Galamian and Frederick
Neumann's original English preface with its bowing and rhythm examples.

This is a work-in-progress version 0.2. The Preface and Chapters 3 and 7 for violin,
viola, and cello are currently engraved; the remaining chapters are
placeholders.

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
The book retains its key spellings, 48-note cycle and seven acceleration
patterns, including the slower warm-up for violin.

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
verify pitch spelling, octave, fingering text and placement.

## Three-octave arpeggios

Run `make arpeggios` to write individual LilyPond, PDF and MuseScore files and
`build/three-octave-arpeggios/Three-Octave-Arpeggios.zip`. Edit the numbered
LilyPond sources in each instrument’s `07-three-octave-arpeggios/` folder.
Each file is one page. Comments such as `% 2.5` identify the second bass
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

```sh
make check book
make snippet SOURCE=ly/01-violin/03-three-octave-scales/004-g-major-scale.ly
make chapter SOURCE=lytex/01-violin/03-three-octave-scales.lytex
```

The finished book is written to `build/book/galamian-scales.pdf`.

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

`make check` checks all 111 examples against the 48-note pattern,
including spelling, octaves, descending melodic minor, fingering coverage
and open strings. It also checks the arpeggios and rejects misplaced or
malformed third rows throughout the book. To generate a
pitch-only draft without overwriting existing music:

```sh
make generate-scale TONIC=cis OCTAVE=3 MODE=melodic-minor CLEF=alto \
  OUTPUT=build/drafts/cis-melodic-minor.ly
```

Clef changes, fingering, shifting and bowing remain instrument-specific
editorial work. Chapter 3 text-layout macros are shared in
`lytex/shared/three-octave-layout.tex`; its hand-chosen page groups remain
in the individual chapter files.
The shared style also fixes paragraph spacing locally, so a chapter's music
system spacing is consistent in the complete book and the standalone preview.

## Continuous PDF release

This book is maintained as a directory in `wang1zhen/scores`. The previous
standalone repository is no longer the upstream. Its release workflow lives in
the parent repository's `.github/workflows/` directory.

Every push to `main` runs the same native LilyPond/LuaLaTeX build on Ubuntu
26.04 in GitHub Actions. A successful build replaces `Galamian-Scales.pdf` in
the rolling `continuous` prerelease. The workflow can also be started manually
from the Actions tab.

## Sources

The reference PDFs in [source/](source/) follow the same instrument numbering
as the LilyPond snippets and book chapters.

| Reference PDF | LilyPond | Chapters |
| --- | --- | --- |
| [Violin](source/01-violin.pdf) | [01-violin](ly/01-violin/) | [01-violin](lytex/01-violin/) |
| [Viola](source/02-viola.pdf) | [02-viola](ly/02-viola/) | [02-viola](lytex/02-viola/) |
| [Cello](source/03-cello.pdf) | [03-cello](ly/03-cello/) | [03-cello](lytex/03-cello/) |

- `ly/00-frontmatter/`: Preface snippets, numbered by first appearance.
- `ly/01-violin/`, `ly/02-viola/`, `ly/03-cello/`: instrument snippets,
  grouped and numbered by chapter.
- `ly/shared/`: shared engraving defaults used by Preface and instrument chapters.
- `lytex/`: Preface and instrument chapter sources, including the current TBD
  placeholders, ordered by Part and Chapter.
- `galamian-scales.lytex`: the ElegantBook/LilyPond-book entry point and
  document-wide configuration.
