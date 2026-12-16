\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key b \minor

    b,4^1_2 d cis b cis d e fis gis ais b cis
    \bar "|"
    d_1 e fis^\markup \fontsize #-3 \bold \center-column { "(4)" "1" }_1 gis ais b cis^\markup \fontsize #-3 \bold "(1)" d \ottava #1 e fis^1_1 gis ais
    \bar "|"
    \break
    b a g fis^3 e_3 \ottava #0 d cis^4 b_4 a g fis e
    \bar "|"
    d cis b a g fis e d cis b d cis
    \bar "||"
  }
}
