\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ais \minor

    ais,4^1_2 cis bis ais bis cis dis eis fisis gisis ais bis
    \bar "|"
    cis_1 dis eis^\markup \fontsize #-3 \bold \center-column { "(4)" "1" }_1 fisis gisis ais bis^\markup \fontsize #-3 \bold "(1)" cis \ottava #1 dis eis^1_1 fisis gisis
    \bar "|"
    \break
    ais gis fis eis^3_1 dis_4 \ottava #0 cis bis^\markup \fontsize #-3 \bold \center-column { "E" "4" } ais gis fis eis dis
    \bar "|"
    cis_3 bis ais gis fis eis dis cis bis ais cis bis
    \bar "||"
  }
}
