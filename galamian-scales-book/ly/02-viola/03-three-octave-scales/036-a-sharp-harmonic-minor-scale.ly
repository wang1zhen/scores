\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ais {
    \stemlessScales
    \clef alto
    \key ais \minor

    ais4^1_2 cis bis ais bis cis dis eis fis_1 gisis^\markup \fontsize #-3 \bold "(4)" ais^1_1 bis
    \bar "|"
    \clef treble cis dis eis fis gisis^\markup \fontsize #-3 \bold "(4)"_1 ais^1 bis_1 cis dis^1_1 eis fis gisis
    \bar "|"
    \break
    ais^4_4 gisis^4_4 fis eis dis cis^3_4 bis ais gisis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } fis^\markup \fontsize #-3 \bold \groupFinger "2)"_4 eis dis
    \bar "|"
    \clef alto cis bis_2 ais gisis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } fis^\markup \fontsize #-3 \bold \groupFinger "2)" eis dis cis bis ais cis bis
    \bar "||"
  }
}
