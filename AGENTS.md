# Score work

- Keep build products, temporary files and caches inside this repository's
  `build/` directories, never `/tmp`.
- Follow [GTM 系列规范](README.md#gtm-系列规范) for new and existing solo
  score books unless the user specifies another design. Preserve Galamian's
  illustrated covers. Reuse `books/shared/cover-style.tex` and its
  `\ViolaEdition` macro for viola arrangements, with “(arranged for Viola)”
  and “中提琴版”. Update the README title table when adding or renaming
  editions. Rebuild and inspect all affected books after shared changes.
- In every current and future score book, use LilyPond staff size **20** for
  both standard and dense music examples and **18** for bowing and rhythm
  examples. Apply the same sizes to front matter, volumes, chapters and
  standalone editions. Resolve sizes from a shared setting. If music does
  not fit, adjust spacing, system breaks or page turns without scaling it
  down. Check the combined book and individual volumes after reflow.
- In the Kreutzer, Bach and Paganini books, edit only `ly/**/*.ily` or
  `book.json`, then run the matching `make kreutzer-musescore`,
  `bach-musescore` or `paganini-musescore` and commit the updated scores with
  `musescore/sources.json`. Add `ALL=1` after changing the exporter. Never
  edit `sources.json` by hand to silence a failing test.
- In the Vamos book, edit only `generate.py` and its hand-written `layout*.ily`,
  `front/` and `build.py`, then run `make vamos vamos-musescore`. The `.ily`
  scores, `viola.ly`, `violin.ly` and `book.json` are generated.
- In the Trott book, edit only `ly/violin/*.ily`, `generate.py`, `layout.ily` and
  `build.py`, then run `make trott trott-musescore`. `ly/viola/`, `violin.ly`,
  `viola.ly` and `book.json` are generated; the viola edition is the violin
  edition a fifth lower. Each study stays on one page.
- Apply the same staff sizes to `studies/moto-perpetuo/`. Keep its LilyPond,
  MuseScore and MusicXML editions aligned at page turns. Check all three
  renders after changing spacing, including a fresh MusicXML import.
- For any Haruhikage musical edit, read `arrangements/haruhikage/AGENTS.md` first and execute
  its MusicXML → LilyPond → AI edit → MusicXML session automatically. The user
  should not have to request the conversion stages separately.
- For any string quartet `.mscz` exported in this repository:
  - Set `audiosettings.json` to `activeSoundProfile: "MuseSounds"` (with `Muse Reverb`
    aux bus) and assign the four string tracks to `Muse Strings` Solo instruments
    (`Violin 1 (Solo)` UID `103`, `Violin 2 (Solo)` UID `104`, `Viola (Solo)` UID `105`,
    `Violoncello (Solo)` UID `106`).
  - Set the chord symbols playback track (`partId: "1"`, `instrumentId: "chord_symbols"`,
    displayed as `Chords.Violin I` in the Mixer, `Muse Keys / Grand Piano` UID `167`)
    volume to `-6 dB`.
  - Strip redundant `<accidental>` tags already implied by the key signature or earlier
    in the same measure before importing into MuseScore.
