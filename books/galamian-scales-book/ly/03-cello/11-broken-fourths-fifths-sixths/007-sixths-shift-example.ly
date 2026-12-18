\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Sixths, way 1): source/03-cello.pdf p97
hideNote = { \once \hide NoteHead \once \hide Stem \once \override NoteColumn.ignore-collision = ##t }

\score {
  \new Staff \with \intervalExample \absolute {
    \cadenzaOn
    \clef bass
    \once \override Score.SpacingSpanner.spacing-increment = #2.5
    d,8\thd[ \slashedGrace { e,8\thd } b,8_3 e,8\thd \slashedGrace { f,8\thd } c8_3]
    \bar ""

  }
  \layout { \context { \Score \override SpacingSpanner.uniform-stretching = ##f } }
}
