\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key bes \major

    bes,4^1_2 d c bes c d ees f g a bes c
    \bar "|"
    d_1 ees^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } f g a bes^\markup \fontsize #-3 \bold "(1)" c_1 d \ottava #1 ees^1_1 f g a
    \bar "|"
    \break
    bes^4_4 a^4_4 g f ees \ottava #0 d^3_3 c bes a^2 g f ees
    \bar "|"
    d_3 c bes a g f ees d c bes d c
    \bar "||"
  }
}
