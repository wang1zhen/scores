\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key cis \minor

    cis,4^1_2 e dis cis dis e fis gis a^1 bis cis dis
    \bar "|"
    e_1 fis gis a bis \ottava #1 cis dis^1_1 e fis^1_1 gis a bis
    \bar "|"
    \break
    cis^4_4 bis^4_4 a gis fis e^4_4 dis cis \ottava #0 bis a gis fis
    \bar "|"
    e dis_2 cis bis a gis^1 fis e dis cis e dis
    \bar "||"
  }
}
