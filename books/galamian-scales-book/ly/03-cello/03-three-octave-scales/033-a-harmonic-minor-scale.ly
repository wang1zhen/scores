\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a, {
    \stemlessScales
    \clef bass
    \key a \minor

    a4^1 c^4 b^3 a b c d^0 e^1 f gis^1 a b
    \bar "|"
    \clef treble c^1_1 d^2_3 e^4_1 f^1_2 gis^2_1 a^3 b^1_1 c d^1 e_1 f^1 gis^2_1
    \bar "|"
    \break
    a^3_2 gis f_2 e^2 d_3 c^2 b a^3_2 gis^2 f^1_2 e^4 d^2_3
    \bar "|"
    \clef bass c b^4_4 a gis f^2 e^1 d^0 c^4 b a c b
    \bar "||"
  }
}
