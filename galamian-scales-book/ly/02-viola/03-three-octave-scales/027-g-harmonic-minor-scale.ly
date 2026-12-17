\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g {
    \stemlessScales
    \clef alto
    \key g \minor

    g4^0_2 bes a g a bes c d ees fis g^1 a
    \bar "|"
    bes_1 c \clef treble d ees fis^\markup \fontsize #-3 \bold "(4)" g^1 a_1 bes c^1_1 d ees fis
    \bar "|"
    \break
    g^4_4 fis^4_4 ees d c bes^3_4 a g fis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } ees^\markup \fontsize #-3 \bold \groupFinger "2)" d \clef alto c
    \bar "|"
    bes a_2 g fis^2 ees d c bes a g bes a
    \bar "||"
  }
}
