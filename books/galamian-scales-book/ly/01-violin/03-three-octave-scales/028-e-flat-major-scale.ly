\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ees \major

    ees,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } g f ees f g aes bes c d ees^1 f
    \bar "|"
    g_1 aes bes c d \ottava #1 ees^1 f_1 g aes^1_1 bes c d
    \bar "|"
    \break
    ees^4_4 d^4_4 c bes aes g^3_3 f ees \ottava #0 d^3_3 c_\markup \fontsize #-3 \bold \circle "R" bes aes
    \bar "|"
    g f ees d^3 c bes aes g f ees g f
    \bar "||"
  }
}
