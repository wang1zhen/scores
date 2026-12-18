\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key fis \minor

    fis,4^1_2 a gis fis gis a b cis d_1 eis^\markup \fontsize #-3 \bold "(4)" fis^1_1 gis
    \bar "|"
    a b cis \ottava #1 d eis^\markup \fontsize #-3 \bold "(4)"_1 fis^1 gis_1 a b^1_1 cis d eis
    \bar "|"
    \break
    fis^4_4 eis^4_4 d cis b a^3_4 gis fis eis^\markup \fontsize #-3 \bold \center-column { "(4)" "3" } d^\markup \fontsize #-3 \bold "(2)"_4 \ottava #0 cis b
    \bar "|"
    a gis_2 fis eis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } d^\markup \fontsize #-3 \bold \groupFinger "2)" cis b a gis fis a gis
    \bar "||"
  }
}
