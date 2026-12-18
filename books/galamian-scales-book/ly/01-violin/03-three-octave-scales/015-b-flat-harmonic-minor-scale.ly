\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key bes \minor

    bes,4^1_2 des c bes c des ees f ges^1_1 a bes c
    \bar "|"
    des ees f^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } ges_1 a bes c^\markup \fontsize #-3 \bold "(1)" des ees^1 f_1 ges a
    \bar "|"
    \break
    bes^4_4 a^4 ges f ees_4 des^4 c bes a ges f ees
    \bar "|"
    des_3 c bes a ges f^1 ees des c bes des c
    \bar "||"
  }
}
