\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key d \minor

    d,4^0_2 f e d e f g a bes cis d^1 e
    \bar "|"
    f_1 g a bes cis^\markup \fontsize #-3 \bold "(4)" \ottava #1 d^1 e_1 f g^1_1 a bes cis
    \bar "|"
    \break
    d^4_4 cis^4_4 bes a g f^3_4 e d \ottava #0 cis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } bes^\markup \fontsize #-3 \bold \groupFinger "2)" a g
    \bar "|"
    f e_2 d cis^2 bes a g f e d f e
    \bar "||"
  }
}
