\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key dis \minor

    dis,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 fis eis dis eis fis gis ais b cisis^\markup \fontsize #-3 \bold "(4)" dis^1 eis
    \bar "|"
    fis_1 gis ais b cisis^\markup \fontsize #-3 \bold "(4)" \ottava #1 dis^1 eis_1 fis gis^1_1 ais b cisis
    \bar "|"
    \break
    dis^4 cisis^4_4 b ais gis fis^3_4 eis dis \ottava #0 cisis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } b^\markup \fontsize #-3 \bold \groupFinger "2)" ais gis
    \bar "|"
    fis eis_2 dis cisis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } b^\markup \fontsize #-3 \bold \groupFinger "2)" ais gis fis eis dis fis eis
    \bar "||"
  }
}
