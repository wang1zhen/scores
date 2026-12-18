\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello, Chapter 12, first chromatic exercise.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass
    cis,4^\thumbSign_\thumbSign d,^1_1 dis,^1_2 e,^2_3 f,^2_1 fis,^3_2
    g,^3_3 gis,^\thumbSign_\thumbSign \bar ""
  }
}
