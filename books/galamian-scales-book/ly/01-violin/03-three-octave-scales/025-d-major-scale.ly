\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key d \major

    d,4^0_2 fis e d e fis g a b cis d^1 e
    \bar "|"
    fis_1 g a b cis \ottava #1 d^1 e_1 fis g^1_1 a b cis
    \bar "|"
    \break
    d^4_4 cis^4_4 b a g fis^3_3 e d \ottava #0 cis^3_3 b a g
    \bar "|"
    fis e d cis^2_4 b a g fis e d fis e
    \bar "||"
  }
}
