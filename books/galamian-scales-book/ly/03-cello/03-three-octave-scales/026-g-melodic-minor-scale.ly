\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g, {
    \stemlessScales
    \clef bass
    \key g \minor

    g4^0 bes^2 a^1 g a bes c d^0 e!^1 fis g a^0
    \bar "|"
    bes^1 c \clef treble d e!^1 fis g a^1 bes c^1 d e!^1 fis
    \bar "|"
    \break
    g^3 f ees d^2 c bes^2 a g^4 f ees d^4 \clef bass c
    \bar "|"
    bes a^0 g^4 f ees d^0 c^4 bes a g bes a
    \bar "||"
  }
}
