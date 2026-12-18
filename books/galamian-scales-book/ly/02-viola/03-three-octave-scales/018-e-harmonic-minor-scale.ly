\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e {
    \stemlessScales
    \clef alto
    \key e \minor

    e4^1_2 g fis e fis g a b c^1_1 dis e fis
    \bar "|"
    g a b^1 c_1 \clef treble dis e fis^1 g a^1 b_1 c dis
    \bar "|"
    \break
    e^4 dis^4 c b a_4 g^4 fis e dis \clef alto c b a
    \bar "|"
    g_3 fis e dis c b^1 a g fis e g fis
    \bar "||"
  }
}
