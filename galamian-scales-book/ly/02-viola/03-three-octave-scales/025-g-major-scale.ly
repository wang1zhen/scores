\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g {
    \stemlessScales
    \clef alto
    \key g \major

    g4^0_2 b a g a b c d e fis g^\markup \fontsize #-3 \bold \underline "1" a
    \bar "|"
    b_1 c \clef treble d e fis g^1 a_1 b c^1_1 d e fis
    \bar "|"
    \break
    g^4_4 fis^4_4 e d c b^3_3 a g fis^3_3 e d \clef alto c
    \bar "|"
    b a g fis^2_4 e d c b a g b a
    \bar "||"
  }
}
