\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a, {
    \stemlessScales
    \clef bass
    \key a \minor

    a4^1 c^4 b^3 a b c d^0 e^1 fis gis a^0 b^1
    \bar "|"
    \clef treble c^2 d^1_4 e^3_1 fis^1_3 gis_1 a b^1_1 c d^1 e fis^1 gis
    \bar "|"
    \break
    a^3 g f e^2 d c^2 b a^3_2 g f_4 e^3_3 d^1_1
    \bar "|"
    \clef bass c^2_2 b a^0 g^4 f e d^0 c^4 b a c b
    \bar "||"
  }
}
