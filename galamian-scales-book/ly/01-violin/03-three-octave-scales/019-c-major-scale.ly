\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key c \major

    c,4^1_2 e d c d e f g a b c d
    \bar "|"
    e_1 f^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } g a b \ottava #1 c^\markup \fontsize #-3 \bold "(1)" d_1 e f^1_1 g a b
    \bar "|"
    \break
    c^4_4 b^4_4 a g f e^3_3 d c \ottava #0 b^2_3 a g f
    \bar "|"
    e d c b a g f e d c e d
    \bar "||"
  }
}
