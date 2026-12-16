\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ais {
    \stemlessScales
    \clef alto
    \key ais \minor

    ais4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } cis bis ais bis cis dis eis fisis_1 gisis ais^\markup \fontsize #-3 \bold \center-column { "D" "1" }_1 bis
    \bar "|"
    \clef treble cis_\markup \fontsize #-3 \bold \underline "(1)" dis eis fisis gisis_1 ais^1 bis_\markup \fontsize #-3 \bold \underline "1" cis dis^1_\markup \fontsize #-3 \bold \underline "1" eis fisis gisis
    \bar "|"
    \break
    ais^4_\markup \fontsize #-3 \bold \underline "4" gis^3_\markup \fontsize #-3 \bold \underline "3" fis eis^\markup \fontsize #-3 \bold \underline "3" dis_3 cis bis^\markup \fontsize #-3 \bold \underline "3" ais_4 gis fis^3 eis dis
    \bar "|"
    \clef alto cis bis_\markup \fontsize #-3 \bold \center-column { \underline "(2)" "(D)" \circle "R" } ais gis_4 fis eis dis cis bis^2 ais cis bis
    \bar "||"
  }
}
