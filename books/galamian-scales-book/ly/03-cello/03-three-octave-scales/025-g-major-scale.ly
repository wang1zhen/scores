\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g, {
    \stemlessScales
    \clef bass
    \key g \major

    g4^0 b^3 a^1 g a b c d^0 e^1 fis g a^0
    \bar "|"
    b^1 c \clef treble d e^1 fis g a^1 b c^1 d e^1 fis
    \bar "|"
    \break
    g^3 fis e d^2 c b^2 a g^4 fis e d^4 \clef bass c
    \bar "|"
    b a^0 g^4 fis e d^0 c^4 b a g b a
    \bar "||"
  }
}
