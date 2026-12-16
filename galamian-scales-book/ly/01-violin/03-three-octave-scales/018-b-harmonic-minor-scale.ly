\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key b \minor

    b,4^1_2 d cis b cis d e fis g^1_1 ais b cis
    \bar "|"
    d e fis g_1 ais b cis^1 d \ottava #1 e^1 fis_1 g ais
    \bar "|"
    \break
    b^4 ais^4 g fis e_4 \ottava #0 d^4 cis b ais g fis e
    \bar "|"
    d_3 cis b ais g fis^1 e d cis b d cis
    \bar "||"
  }
}
