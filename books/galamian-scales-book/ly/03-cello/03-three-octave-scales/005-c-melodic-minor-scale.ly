\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c, {
    \stemlessScales
    \clef bass
    \key c \minor

    c4^0 ees^2 d^1 c d ees f g^0 a^1 b c d^0
    \bar "|"
    ees^1 f g a^0 b^1 c \clef treble d^4_1 ees^1_2 f_1 g_2 a^1_1 b
    \bar "|"
    \break
    c^3_3 bes aes g^4_2 f ees_2 d^4_1 \clef bass c^2_2 bes aes^4 g f
    \bar "|"
    ees^4 d c bes^2 aes g^0 f^4 ees d c ees d
    \bar "||"
  }
}
