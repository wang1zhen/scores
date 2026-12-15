# MusicXML import: duration repair changes explicit hairpin offsets

Investigation date: 2026-11-12. Issue category: **Import/export issue**.

## Summary

MuseScore Studio 4.7.6 applies its tuplet/duration rounding-error correction to
direction offsets as well. A hairpin stop that is exactly representable at the
native 480 ticks per quarter is changed from 1202 to 1200 ticks when an unrelated
eighth-note measure is present. Removing that measure preserves 1202.

The change is already present in the imported MSCZ; re-exporting MusicXML adds
no further drift. This is not just ordinary nearest-tick rounding or equivalent
XML placement across a barline.

## Environment

- MuseScore Studio 4.7.6, official x86_64 AppImage, build `261022093`.
- Release revision: `96480d58445e3b24b230a3fe7d4725d639aa2eb3`.
- Debian GNU/Linux 13 (trixie), x86_64.
- Verified with the CLI and isolated offscreen configuration. No GUI recording.
- Latest nightly and older releases: not tested; regression status unknown.

## Reproduce

Download and extract [repro.zip](repro.zip). Its music is entirely synthetic;
no original song, private paths or external assets are needed.

1. Open `minimal.musicxml` in MuseScore and save it as an MSCZ.
2. Export that MSCZ as uncompressed MusicXML.
3. Compare the wedge stop in measure 2, accounting for divisions and the XML cursor.
4. Repeat with the supplied no-eighth-note control, or remove measure 1 from the input.

Verified command-line equivalents:

```sh
mscore -o imported.mscz minimal.musicxml
mscore -o exported.musicxml imported.mscz
```

Measure 1 contains six eighth notes. Measure 2 has `divisions=480`, a dotted-half
G4 of duration 1440, and direction offsets 240 (start) and 1202 (stop) before the note.

| Input/context | Expected stop, native ticks | MSCZ and exported result |
| --- | ---: | ---: |
| Stop 1200, eighth-note measure present | 1200 | 1200 |
| Stop 1202, eighth-note measure present | 1202 | **1200** |
| Stop 1202, no eighth-note measure | 1202 | 1202 |
| Stop 1206, eighth-note measure present | 1206 | 1206 |

The original divisions-256 shape is also reproduced synthetically: offset 641
changes to an equivalent 640, rather than the ordinary nearest-tick result.
Across 15 cases / 30 successful conversions, the stop parsed independently from
MSCX always agrees with the exported XML. Both `sound="yes"`/`"no"` and
layout-attributed variants reproduce the snap.

## Source-level cause

Pinned release source:

- [Direction offset parsing](https://github.com/musescore/MuseScore/blob/96480d58445e3b24b230a3fe7d4725d639aa2eb3/src/importexport/musicxml/internal/import/importmusicxmlpass2.cpp#L3464-L3469)
  calls `m_pass1.calcTicks(...)` for `<offset>`.
- [calcTicks](https://github.com/musescore/MuseScore/blob/96480d58445e3b24b230a3fe7d4725d639aa2eb3/src/importexport/musicxml/internal/import/importmusicxmlpass1.cpp#L3573-L3608)
  repairs fractions with denominators greater than 64 using seen note-duration denominators.
- [Threshold and state](https://github.com/musescore/MuseScore/blob/96480d58445e3b24b230a3fe7d4725d639aa2eb3/src/importexport/musicxml/internal/import/importmusicxmlpass1.h#L248-L250)
  specify a five-tick threshold.

Here `1202/(4*480) = 601/960` whole notes. With an eighth-note denominator,
the grid is `1920/8 = 240` ticks; `1202 % 240 = 2 <= 5`, so the repair produces
`5/8` whole notes, or 1200 ticks. The source comments describe correcting rounded
tuplet durations and subsequent backup elements, but explicit offsets share that path.

Related history: [#8742](https://github.com/musescore/MuseScore/pull/8742),
[#8766](https://github.com/musescore/MuseScore/pull/8766),
[#19972](https://github.com/musescore/MuseScore/pull/19972).
These explain the implementation history, not acknowledgment of this side effect.
The same logic was inspected in development source revision
`4c350f01436759e2f3e9a625014d087817ea2245`; no nightly runtime test was performed.

Is applying duration repair to explicit direction offsets intentional? Could
offset conversion preserve native-tick positions without changing tuplet/backup repair?

## Scope and evidence

This is an encoded-anchor preservation report, not proof of audible playback or
visible engraving damage. See the separate appearance/playback semantics in the
[MusicXML offset specification](https://www.w3.org/2021/06/musicxml40/musicxml-reference/elements/offset/).
The primary fixture omits `default-x` to avoid a layout override.

The ZIP includes input, imported MSCZ, exported XML, controls and compact results.
SHA-256: `812c6f3c1505bd625cc621354f93ba4e5b508212cad26a788e6357eab964205e`.
Its README is the investigation draft prepared before issue publication.
