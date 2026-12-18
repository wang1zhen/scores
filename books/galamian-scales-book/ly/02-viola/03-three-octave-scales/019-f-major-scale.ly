\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f {
    \stemlessScales
    \clef alto
    \key f \major

    f4^1_2 a g f g a bes c d e f g
    \bar "|"
    a_1 bes^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } c \clef treble d e f^\markup \fontsize #-3 \bold "(1)" g_1 a bes^1_1 c d e
    \bar "|"
    \break
    f^4_4 e^4_4 d c bes a^3_3 g f e^2_3 d \clef alto c bes
    \bar "|"
    a g f e d c bes a g f a g
    \bar "||"
  }
}
