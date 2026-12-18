\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key g \major

    g4^1_2 b a g a b c d e_1 fis g^1 a
    \bar "|"
    b c d_1 \ottava #1 e fis_1 g^1 a_1 b c^1_1 d e fis
    \bar "|"
    \break
    g^4_4 fis^4_4 e d c b^3_3 a g fis^3_4 e \ottava #0 d c
    \bar "|"
    b_3 a g fis^3 e d c b a g b a
    \bar "||"
  }
}
