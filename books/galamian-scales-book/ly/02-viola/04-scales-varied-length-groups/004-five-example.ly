\version "2.24.4"
\include "ly/shared/exercise.ily"

% Footnote example (A major): the two highest notes, a half-step, take the same finger.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key a \major cis'''4_1 d''' e'''^1 fis'''_1 gis''' \bar "|"
    a'''^3_2 gis'''^3_2 fis''' e'''_2 d'''^3
  }
}
