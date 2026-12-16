\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key d \minor

    d,4^0_2 f e d e f g a b cis d^1 e
    \bar "|"
    f g a b cis \ottava #1 d^1_1 e f g^1_1 a b cis
    \bar "|"
    \break
    d^4_4 c^3_3 bes a^3 g_3 f e^\markup \fontsize #-3 \bold \center-column { "E" "4" } d_4 \ottava #0 c bes a^3 g
    \bar "|"
    f e d c bes a g f e d f e
    \bar "||"
  }
}
