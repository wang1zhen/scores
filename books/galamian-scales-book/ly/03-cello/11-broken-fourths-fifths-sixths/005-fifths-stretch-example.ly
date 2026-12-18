\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fifths, way 1): source/03-cello.pdf p96
hideNote = { \once \hide NoteHead \once \hide Stem \once \override NoteColumn.ignore-collision = ##t }

\score {
  \new Staff \with \intervalExample \absolute {
    \cadenzaOn
    \clef bass
    \once \override Score.SpacingSpanner.spacing-increment = #2.5
    d,8\thd\extDown[ a,_3 \slashedGrace { d,8\thd } e,8\thd\extDown b,_3]
    \bar ""

  }
  \layout { \context { \Score \override SpacingSpanner.uniform-stretching = ##f } }
}
