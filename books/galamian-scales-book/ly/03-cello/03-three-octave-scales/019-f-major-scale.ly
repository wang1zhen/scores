\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f, {
    \stemlessScales
    \clef bass
    \key f \major

    f4^1 a^4 g^2 f^1 g^0_2 a^1_4 bes_1 c d^0_4 e^1_1 f g
    \bar "|"
    a^0 bes^1 c^2 \clef treble d^1 e f g^1 a bes^1 c d^1 e
    \bar "|"
    \break
    f^3 e d c^2 bes a^2 g f^4 e d \clef bass c^2 bes
    \bar "|"
    a^0 g^4 f e d^0_4 c^4 bes a_4 g^0_2 f^1_1 a^4 g^2
    \bar "||"
  }
}
