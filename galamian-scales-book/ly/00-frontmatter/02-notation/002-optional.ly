\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

% Viola, Chapter 7, C series, No. 5.
\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    \clef alto
    c4 e^3_2 \parenthesize g_0 bes^2_2 c'^1_3 e'_\markup \fontsize #-3 \bold \center-column { "1" "D" }
    \parenthesize g'_1 bes'^2_3 \bar ""
  }
}
