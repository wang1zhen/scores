\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Sixths, way 1): source/02-viola.pdf p87-89
hideNote = { \once \hide NoteHead \once \hide Stem \once \override NoteColumn.ignore-collision = ##t }

\score {
  \new Staff \with \intervalExample \absolute {
    \cadenzaOn
    \clef alto
    \once \override Score.SpacingSpanner.spacing-increment = #2.5
    d8_1[( \slashedGrace { e8_1) } b8_4 e8_1( \slashedGrace { f8_1) } c'8_4]
    \bar ""

  }
  \layout { \context { \Score \override SpacingSpanner.uniform-stretching = ##f } }
}
