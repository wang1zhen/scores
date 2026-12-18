\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis {
    \stemlessScales
    \clef alto
    \key cis \minor

    cis4^1 e^3_3 dis cis dis e fis gis a^1_2 bis cis dis
    \bar "|"
    e fis gis^1_1 a bis cis \clef treble dis e fis^1 gis_1 a bis
    \bar "|"
    \break
    cis^4 bis^4 a gis fis_3 e^\markup \fontsize #-3 \bold \center-column { "A" "4" } dis \clef alto cis bis a gis fis
    \bar "|"
    e dis cis bis_3 a_2 gis^1 fis^4 e dis cis e dis
    \bar "||"
  }
}
