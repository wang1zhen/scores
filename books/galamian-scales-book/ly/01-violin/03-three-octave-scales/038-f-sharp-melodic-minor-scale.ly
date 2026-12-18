\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key fis \minor

    fis,4^1_2 a gis fis gis a b cis dis_1 eis fis^1_1 gis
    \bar "|"
    a b cis \ottava #1 dis eis_1 fis^1 gis_1 a b^1_1 cis dis eis
    \bar "|"
    \break
    fis^4_4 e^3_3 d cis^3 b_3 a gis^3 fis_4 e d^3 \ottava #0 cis b
    \bar "|"
    a gis fis e_4 d cis b a gis^2 fis a gis
    \bar "||"
  }
}
