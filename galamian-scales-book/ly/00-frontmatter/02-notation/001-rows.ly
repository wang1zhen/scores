\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

% Descending excerpt from Viola, Chapter 3, C major.
\score {
  \new Staff \relative c''' {
    \stemlessScales
    \clef treble
    c4^4_\markup \fingerRows "" "4" b^4_\markup \fingerRows "3" "4"
    a g f^1_3 e^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_\markup \fingerRows "" "2"
    d \bar ""
  }
}
