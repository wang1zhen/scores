\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key b \major

    b,4^1_2 dis cis b cis dis e fis gis ais b cis
    \bar "|"
    dis_1 e^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } fis gis ais b^\markup \fontsize #-3 \bold "(1)" cis_1 dis \ottava #1 e^1_1 fis gis ais
    \bar "|"
    \break
    b^4_4 ais^4_4 gis fis e \ottava #0 dis^3_3 cis b ais^2_3 gis fis e
    \bar "|"
    dis cis b ais gis fis e dis cis b dis cis
    \bar "||"
  }
}
