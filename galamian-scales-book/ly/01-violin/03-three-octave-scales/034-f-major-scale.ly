\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key f \major

    f,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "D" } a g f g a bes c d_1 e f^1 g
    \bar "|"
    a bes c_1 \ottava #1 d e_1 f^1 g_1 a bes^1_1 c d e
    \bar "|"
    \break
    f^4 e^4_4 d c bes a^3_3 g f e^3_\markup \fontsize #-3 \bold \center-column { "4" "E" } d \ottava #0 c bes
    \bar "|"
    a_3 g f e^3 d c bes a g f a g
    \bar "||"
  }
}
