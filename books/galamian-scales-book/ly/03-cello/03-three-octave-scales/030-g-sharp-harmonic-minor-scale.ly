\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis, {
    \stemlessScales
    \clef bass
    \key gis \minor

    gis4^1 b^4 ais^3 gis ais b cis^1 dis e! fisis^1_\markup \fontsize #-3 \bold \center-column { "1" "II" } gis_2 ais_1
    \bar "|"
    b^1_2 cis^2_4 \clef treble dis^4_\markup \fontsize #-3 \bold \center-column { "1" "I" } e!^1_2 fisis^3_1 gis^4 ais^1_1 b cis^1 dis_1 e!^1 fisis^2_1
    \bar "|"
    \break
    gis^3_2 fisis e!_2 dis^2 cis_3 b^2 ais gis^4_2 fisis^3 e!_2 dis^4 \clef bass cis_\markup \fontsize #-3 \bold \center-column { "4" "II" }
    \bar "|"
    b ais^4 gis_2 fisis e!^4_4 dis cis b^4 ais gis b ais
    \bar "||"
  }
}
