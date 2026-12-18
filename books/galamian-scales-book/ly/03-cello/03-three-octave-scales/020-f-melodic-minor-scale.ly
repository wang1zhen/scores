\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f, {
    \stemlessScales
    \clef bass
    \key f \minor

    f4^1 aes^4 g^3 f^1 g^3_0 aes^4_1 bes^1_2 c d^4_0 e^1_1 f g
    \bar "|"
    aes^1 bes c \clef treble d^1 e f g^1 aes bes^1 c d^1 e
    \bar "|"
    \break
    f^3 ees des c^2 bes aes^2 g f^4 ees des \clef bass c^4 bes
    \bar "|"
    aes g^4 f ees des^4 c bes aes^4 g f aes g
    \bar "||"
  }
}
