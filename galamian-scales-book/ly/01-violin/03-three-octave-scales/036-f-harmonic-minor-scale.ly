\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key f \minor

    f,4^1_2 aes g f g aes bes c des_1 e^\markup \fontsize #-3 \bold "(4)" f^1_1 g
    \bar "|"
    aes bes c \ottava #1 des e^\markup \fontsize #-3 \bold "(4)"_1 f^1 g_1 aes bes^1_1 c des e
    \bar "|"
    \break
    f^4_4 e^4_4 des c bes aes^3_4 g f e^\markup \fontsize #-3 \bold \center-column { "(4)" "3" } des^\markup \fontsize #-3 \bold "(2)"_4 \ottava #0 c bes
    \bar "|"
    aes g_2 f e^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } des^\markup \fontsize #-3 \bold \groupFinger "2)" c bes aes g f aes g
    \bar "||"
  }
}
