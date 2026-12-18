\version "2.24.4"
\include "ly/shared/exercise.ily"

% Footnote example (E major): the two highest notes, a half-step, take the same finger.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key e \major \ottava #1 gis'''4_1 a''' b'''^1 cis''''_1 dis'''' \bar ";"
    e''''^3_2 dis''''^3_2 cis'''' b'''_2 a'''^3 \ottava #0
  }
}
