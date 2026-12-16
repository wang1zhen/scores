\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c, {
    \stemlessScales
    \clef bass
    \key c \minor

    c4^0 ees^2 d^1 c d ees f g^0 aes^1 b^4_3 c^1_4 d_0
    \bar "|"
    ees_1 f^1_2 g aes b^1 c \clef treble d^4_1 ees^1 f g_1 aes^1 b^2_1
    \bar "|"
    \break
    c^3_2 b aes_2 g^4 f_4 ees d^4_1 \clef bass c^2_4 b aes^4 g_4 f
    \bar "|"
    ees^4 d_0 c_4 b^4_3 aes^1_1 g^0 f^4 ees d c ees d
    \bar "||"
  }
}
