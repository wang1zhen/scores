# Galamian Scales

An ElegantBook/LilyPond edition of Galamian scale and arpeggio exercises for
violin, viola, and cello. The front matter includes Ivan Galamian and Frederick
Neumann's original English preface with its bowing and rhythm examples.

This is a work-in-progress version 0.2. The Preface and Chapter 3 for violin,
viola, and cello are currently engraved; the remaining chapters are
placeholders.

The completed three-octave scales use the scale-degree form
`132123456712 | 345671234567 | 176543217654 | 321765432132`, without an
additional final tonic.

## Requirements

- The sources target LilyPond 2.24.4; local builds are also verified with 2.26.0.
- LuaLaTeX and `latexmk` for the complete book.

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

`make check` verifies all 108 completed scales against the 48-note pattern,
including spelling, octaves and descending melodic minor. To generate a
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
