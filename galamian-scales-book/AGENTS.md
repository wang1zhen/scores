# Galamian edition

Follow [Fingering conventions](README.md#fingering-conventions) for every
chapter and instrument in this directory. Keep the numbered LilyPond files
as the source for both the book and the standalone editions. Use the shared
`\fingerRows` command for the two lower rows when a third fingering is
present. Preserve alternate fingers and optional noteheads separately.

Run `make check` after changing fingerings. Check the corresponding LilyPond
and MuseScore previews, including notes with a blank second row.
