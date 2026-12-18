\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fifths, way 2): source/01-violin.pdf p62-64
hideNote = { \once \hide NoteHead \once \hide Stem \once \override NoteColumn.ignore-collision = ##t }

\score {
  \new Staff \with \intervalExample \absolute {
    \cadenzaOn
    \clef treble
    \once \override Score.SpacingSpanner.spacing-increment = #2.5
    a8_1\extDown[ e'_4 \slashedGrace { a8_1( } b8_1)\extDown f'_4]
    \bar ""

  }
  \layout { \context { \Score \override SpacingSpanner.uniform-stretching = ##f } }
}
