\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key g \minor

    g,4 bes a g a bes c d e! fis g^1_3 a
    \bar "|"
    bes c d_1 e! fis g a bes c d^1_1 e! fis
    \bar "|"
    \break
    g f ees d^3_1 c_3 bes a^3 g f ees d_3 c
    \bar "|"
    bes a g f ees d c bes a g bes a
    \bar "||"
  }
}
