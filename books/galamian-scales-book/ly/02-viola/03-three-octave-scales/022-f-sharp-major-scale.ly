\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis {
    \stemlessScales
    \clef alto
    \key fis \major

    fis4^1_2 ais gis fis gis ais b cis dis eis fis gis
    \bar "|"
    ais_1 b^\markup \fontsize #-3 \bold \center-column { "D" "1" } cis \clef treble dis eis fis^\markup \fontsize #-3 \bold "(1)" gis_1 ais b^1_1 cis dis eis
    \bar "|"
    \break
    fis^4_4 eis^4_4 dis cis b ais^3_3 gis fis eis^2_3 dis \clef alto cis b
    \bar "|"
    ais gis fis eis dis cis b ais gis fis ais gis
    \bar "||"
  }
}
