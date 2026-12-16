\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d, {
    \stemlessScales
    \clef bass
    \key d \minor

    d4^1 f^4 e^3 d e f g^0 a^1 b cis d^0 e^1
    \bar "|"
    f g a^0 b^1 cis \clef treble d e^1 f^2 g^1 a^2 b^1 cis
    \bar "|"
    \break
    d^3 c bes a^2 g f^2 e d^4 \clef bass c bes a^0 g^4
    \bar "|"
    f e d^0 c^4 bes a g^0 f^4 e d f e
    \bar "||"
  }
}
