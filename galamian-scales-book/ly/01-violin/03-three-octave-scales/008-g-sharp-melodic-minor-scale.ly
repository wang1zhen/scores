\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key gis \minor

    gis,4 b^3_3 ais gis ais b cis dis^1 eis^2_2 fisis^3_3 gis^4_4 ais
    \bar "|"
    b^2 cis_1 dis^1 eis fisis gis ais b_1 cis dis^1_1 eis fisis
    \bar "|"
    \break
    gis fis e dis^3 cis_3 b ais^\markup \fontsize #-3 \bold \center-column { "E" "4" } gis^3 fis^2 e^0 dis^4 cis
    \bar "|"
    b ais gis^4 fis e dis cis^4 b_3 ais gis b ais
    \bar "||"
  }
}
