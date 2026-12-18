\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key cis \minor

    cis,4^1_2 e dis cis dis e fis gis ais bis cis dis
    \bar "|"
    e fis gis^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } ais bis \ottava #1 cis_1 dis^\markup \fontsize #-3 \bold "(1)" e fis_1 gis^1 ais bis
    \bar "|"
    \break
    cis^4_4 b^3_3 a gis^3 fis_3 e dis^4 cis_4 \ottava #0 b a gis fis
    \bar "|"
    e dis cis b a gis fis e dis cis e dis
    \bar "||"
  }
}
