\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis {
    \stemlessScales
    \clef alto
    \key gis \minor

    gis4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { \underline "2" "C" } b ais gis ais b cis dis eis fisis gis^1 ais
    \bar "|"
    b_\markup \fontsize #-3 \bold \underline "(1)" cis \clef treble dis eis fisis gis^1_1 ais_\markup \fontsize #-3 \bold \underline "(1)" b cis^1_\markup \fontsize #-3 \bold \underline "1" dis eis fisis
    \bar "|"
    \break
    gis^4_\markup \fontsize #-3 \bold \underline "4" fis^3_\markup \fontsize #-3 \bold \underline "3" e dis^\markup \fontsize #-3 \bold \underline "3" cis_3 b ais^\markup \fontsize #-3 \bold \underline "3" gis_4 fis e^3_\markup \fontsize #-3 \bold \center-column { \underline "(4)" "(D)" } dis_\markup \fontsize #-3 \bold \circle "R" \clef alto cis
    \bar "|"
    b ais gis fis e dis cis b ais^2 gis b ais
    \bar "||"
  }
}
