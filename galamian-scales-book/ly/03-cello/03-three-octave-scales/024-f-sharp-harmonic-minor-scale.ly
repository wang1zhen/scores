\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis, {
    \stemlessScales
    \clef bass
    \key fis \minor

    fis4^1 a^4 gis^3 fis gis a b^1 cis d eis^1 fis gis
    \bar "|"
    a^0 b^1 cis^3 \clef treble d^1_4 eis^3_1 fis^4 gis^1_1 a_2 b^1_3 cis_1 d^1 eis^2_1
    \bar "|"
    \break
    fis^3_2 eis d_2 cis^2 b_3 a^2 gis fis^4_2 eis d_4 \clef bass cis^3_3 b
    \bar "|"
    a^0 gis^4 fis eis d^4 cis b a^4 gis fis a gis
    \bar "||"
  }
}
