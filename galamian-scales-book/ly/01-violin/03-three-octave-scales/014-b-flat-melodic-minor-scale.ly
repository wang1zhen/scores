\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key bes \minor

    bes,4^1_2 des c bes c des ees f g a bes c
    \bar "|"
    des_1 ees f^\markup \fontsize #-3 \bold \center-column { "(4)" "1" }_1 g a bes c^\markup \fontsize #-3 \bold "(1)" des ees f^1_1 g a
    \bar "|"
    \break
    bes aes ges f^3_1 ees_4 des c^\markup \fontsize #-3 \bold \center-column { "E" "4" } bes aes ges f ees
    \bar "|"
    des_3 c bes aes ges f ees des c bes des c
    \bar "||"
  }
}
