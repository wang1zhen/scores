\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis, {
    \stemlessScales
    \clef bass
    \key cis \minor

    cis4^1 e^4 dis^3 cis dis e fis^1 gis a bis cis dis
    \bar "|"
    e^1 fis gis a^0 bis^1 cis^2 \clef treble dis^4_1 e^1_2 fis_4 gis_1 a^1 bis^2_1
    \bar "|"
    \break
    cis^3_2 bis a_2 gis^4 fis_4 e dis^4_1 \clef bass cis^2_2 bis^1 a^0 gis^4 fis
    \bar "|"
    e dis^4 cis bis a^4 gis fis e^4 dis cis e dis
    \bar "||"
  }
}
