\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key c \minor

    c,4^1_2 ees d c d ees f g a b c d
    \bar "|"
    ees f g^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } a b \ottava #1 c_1 d^\markup \fontsize #-3 \bold "(1)" ees f_1 g^1 a b
    \bar "|"
    \break
    c^4_4 bes^3_3 aes g^3 f_3 ees d^4 c_4 \ottava #0 bes aes g f
    \bar "|"
    ees d c bes aes g f ees d c ees d
    \bar "||"
  }
}
