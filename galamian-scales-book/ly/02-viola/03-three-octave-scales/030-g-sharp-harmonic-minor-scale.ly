\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis {
    \stemlessScales
    \clef alto
    \key gis \minor

    gis4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_2 b ais gis ais b cis dis e! fisis^\markup \fontsize #-3 \bold "(4)" gis^1 ais
    \bar "|"
    b_1 cis \clef treble dis e! fisis^\markup \fontsize #-3 \bold "(4)" gis^1 ais_1 b cis^1_1 dis e! fisis
    \bar "|"
    \break
    gis^4 fisis^4_4 e! dis cis b^3_4 ais gis fisis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } e!^\markup \fontsize #-3 \bold \groupFinger "2)" dis \clef alto cis
    \bar "|"
    b ais_2 gis fisis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } e!^\markup \fontsize #-3 \bold \groupFinger "2)" dis cis b ais gis b ais
    \bar "||"
  }
}
