\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes {
    \stemlessScales
    \clef alto
    \key bes \minor

    bes4^1_2 des c bes c des ees f ges_1 a^\markup \fontsize #-3 \bold "(4)" bes^1_1 c
    \bar "|"
    \clef treble des ees f ges a^\markup \fontsize #-3 \bold "(4)"_1 bes^1 c_1 des ees^1_1 f ges a
    \bar "|"
    \break
    bes^4_4 a^4_4 ges f ees des^3_4 c bes a^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } ges^\markup \fontsize #-3 \bold \groupFinger "2)"_4 f ees
    \bar "|"
    \clef alto des c_2 bes a^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } ges^\markup \fontsize #-3 \bold \groupFinger "2)" f ees des c bes des c
    \bar "||"
  }
}
