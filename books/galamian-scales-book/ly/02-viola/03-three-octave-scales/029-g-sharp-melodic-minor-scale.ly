\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis {
    \stemlessScales
    \clef alto
    \key gis \minor

    gis4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fingerRows "2 C" "2 C" b ais gis ais b cis dis eis fisis gis^1 ais
    \bar "|"
    b_\markup \fingerRows "" "1" cis \clef treble dis eis fisis gis^1_1 ais_\markup \fingerRows "" "1" b cis^1_\markup \fingerRows "1" "1" dis eis fisis
    \bar "|"
    \break
    gis^4_\markup \fingerRows "4" "4" fis^3_\markup \fingerRows "3" "3" e dis^3_\markup \fingerRows "" "3" cis_3 b ais^3_\markup \fingerRows "" "3" gis_4 fis e^3_\markup \fingerRows "" "4 D" dis_\markup \fontsize #-3 \bold \circle "R" \clef alto cis
    \bar "|"
    b ais gis fis e dis cis b ais^2 gis b ais
    \bar "||"
  }
}
