\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f {
    \stemlessScales
    \clef alto
    \key f \minor

    f4^1_2 aes g f g aes bes c des^1 e f g
    \bar "|"
    aes_1 bes c \clef treble des e f g^1_1 aes bes^1_1 c des e
    \bar "|"
    \break
    f^4_4 e^4_4 des c bes aes^3_4 g f e des \clef alto c bes
    \bar "|"
    aes^2 g_2 f e des c^1 bes aes g f aes g
    \bar "||"
  }
}
