\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key des \major

    des,4^1_2 f ees des ees f ges aes bes c des ees
    \bar "|"
    f_1 ges^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } aes bes c \ottava #1 des^\markup \fontsize #-3 \bold "(1)" ees_1 f ges^1_1 aes bes c
    \bar "|"
    \break
    des^4_4 c^4_4 bes aes ges f^3_3 ees des \ottava #0 c^2_3 bes aes ges
    \bar "|"
    f ees des c bes aes ges f ees des f ees
    \bar "||"
  }
}
