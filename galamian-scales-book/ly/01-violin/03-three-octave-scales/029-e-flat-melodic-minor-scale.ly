\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ees \minor

    ees,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } ges f ees f ges aes bes c d ees^1 f
    \bar "|"
    ges aes bes c d ees^1_1 f \ottava #1 ges aes^1_1 bes c d
    \bar "|"
    \break
    ees^4_4 des^3_3 ces bes^3 aes_3 ges \ottava #0 f^3 ees_4 des ces^3 bes aes
    \bar "|"
    ges f ees des ces bes aes ges f^2 ees ges f
    \bar "||"
  }
}
