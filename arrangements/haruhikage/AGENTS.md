# Haruhikage editing rules

- Keep `source/haruhikage_melody.musicxml` unchanged as the source reference.
- The user edits and reviews in MuseScore. The latest manually exported MusicXML
  is the input authority; `ly/*.ily` is the AI editing representation for a session.
  Do not start from stale LilyPond when there is a new MuseScore export.
- Before EVERY requested musical edit, automatically run `make ai-begin` at the
  repository root. If the user supplies a file, use `make ai-begin SOURCE="path"`.
  Otherwise the script checks `inbox/current.musicxml`, the last manual source,
  and the last successful review, in that order. An active session resumes safely.
  A fresh checkout without a local session uses `musescore/haruhikage.musicxml`
  unless a new export is supplied.
- After editing `ly/*.ily`, automatically run `make ai-finish`. It builds all
  previews, exports the full four-part MusicXML with chord symbols, validates it
  and verifies that local MuseScore can import it. Do not declare the edit done
  until this succeeds. Return the link to `build/haruhikage/review/haruhikage.musicxml`
  and describe the changed parts/measures. No separate user request is needed.
- Session input, before/after LilyPond snapshots and versioned review files live
  under `build/haruhikage/cycles/`. Keep the baseline and workflow state intact.
  Do not hand-edit the output MusicXML to bypass a failed conversion.
- Keep `project.json` and `global.ily` unchanged during an active session. Put
  meter/key/clef changes inline in every affected part. Inserting/deleting bars
  requires a new MuseScore export. The current python-ly bridge rejects double
  stops, tuplets and edited `\\after` constructs; if encountered, report the exact
  limitation instead of silently dropping notation or delivering a stale review.
- Only the original two-violin transcription needs Viola/Cello placeholders.
  The archived 111-measure review already has four composed parts.
- Use absolute Dutch pitch spelling and explicit durations. Preserve sequential
  `% @measure N` markers. Keep all four parts aligned with `project.json`.
- Work on the requested part and bar range. Record what changed and why.
- Keep chord symbols in `ly/chords.ily` and engraving outside instrumental music.
  Constant key/time/tempo belongs in `ly/global.ily`; inline context changes must
  appear in each affected part for excerpt export to recover them correctly.
- For returned excerpts, check every hash in `return/merge.json` immediately before
  merging. Replace only its specified bars, preserve surrounding context and
  recheck slur/tie/dynamic continuity. Never replace the whole master with an import.
- `make ai-finish` runs `score`, `parts`, and `midi`; inspect the resulting change.
- Do not assume a generated MIDI default tempo is the original song tempo.
