\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c, {
    \stemlessScales
    \clef bass
    \key c \major

    c4^0 e^3 d^1 c d e f g^0 a^1 b c d^0
    \bar "|"
    e^1 f g a^0 b^1 c \clef treble d^4_1 e^1_\markup \fontsize #-3 \bold \center-column { "3" "(2)" } f_1 g_2 a^1_1 b
    \bar "|"
    \break
    c^3_3 b a g^4_2 f e_\markup \fontsize #-3 \bold \center-column { "3" "(2)" } d^4_1 \clef bass c^2_2 b a^0 g^4 f
    \bar "|"
    e d^0 c^4 b a g^0 f^4 e d c e d
    \bar "||"
  }
}
