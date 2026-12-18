\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ees \minor

    ees,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 ges f ees f ges aes bes ces d^\markup \fontsize #-3 \bold "(4)" ees^1 f
    \bar "|"
    ges_1 aes bes ces d^\markup \fontsize #-3 \bold "(4)" ees^1 f_1 \ottava #1 ges aes^1_1 bes ces d
    \bar "|"
    \break
    ees^4 d^4_4 ces bes aes ges^3_4 \ottava #0 f ees d^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } ces^\markup \fontsize #-3 \bold \groupFinger "2)" bes aes
    \bar "|"
    ges f_2 ees d^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } ces^\markup \fontsize #-3 \bold \groupFinger "2)" bes aes ges f ees ges f
    \bar "||"
  }
}
