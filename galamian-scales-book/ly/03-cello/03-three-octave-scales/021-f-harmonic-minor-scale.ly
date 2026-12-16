\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f, {
    \stemlessScales
    \clef bass
    \key f \minor

    f4^1 aes^4 g^3 f g^3 aes bes^1 c des e^1_1 f_2 g_1
    \bar "|"
    aes^1 bes c^4_1 \clef treble des^1_2 e^3_1 f^4 g^1_1 aes bes^1 c_1 des^1 e^2_1
    \bar "|"
    \break
    f^3_2 e des_2 c^2 bes_3 aes^2 g f^4_2 e des_2 \clef bass c^4 bes_4
    \bar "|"
    aes g^4 f^2_2 e des^4 c bes aes^4 g f aes g
    \bar "||"
  }
}
