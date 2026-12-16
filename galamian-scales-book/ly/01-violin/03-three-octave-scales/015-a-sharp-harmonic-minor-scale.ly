\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ais \minor

    ais,4^1_2 cis bis ais bis cis dis eis fis^1_1 gisis ais bis
    \bar "|"
    cis dis eis^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } fis_1 gisis ais bis^\markup \fontsize #-3 \bold "(1)" cis \ottava #1 dis^1 eis_1 fis gisis
    \bar "|"
    \break
    ais^4_4 gisis^4 fis eis dis_4 \ottava #0 cis^4 bis ais gisis fis eis dis
    \bar "|"
    cis_3 bis ais gisis fis eis^1 dis cis bis ais cis bis
    \bar "||"
  }
}
