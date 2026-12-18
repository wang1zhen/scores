\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Sixths, way 1): source/01-violin.pdf p62-64
hideNote = { \once \hide NoteHead \once \hide Stem \once \override NoteColumn.ignore-collision = ##t }

\score {
  \new Staff \with \intervalExample \absolute {
    \cadenzaOn
    \clef treble
    \once \override Score.SpacingSpanner.spacing-increment = #2.5
    a8_1[( \slashedGrace { b8_1) } f'8_4 b8_1( \slashedGrace { c'8_1) } g'8_4]
    \bar ""

  }
  \layout { \context { \Score \override SpacingSpanner.uniform-stretching = ##f } }
}
