\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis {
    \stemlessScales
    \clef alto
    \key cis \minor

    cis4^1 e^3_3 dis cis dis e_\markup \fingerRows "" "2" fis gis^1_\markup \fingerRows "" "4" ais^2_\markup \fingerRows "2" "1" bis^3_\markup \fingerRows "3" "2" cis^4_\markup \fingerRows "4" "3" dis_\markup \fingerRows "" "4"
    \bar "|"
    e^2_\markup \fingerRows "" "1" fis_\markup \fingerRows "1" "2" gis^1_\markup \fingerRows "" "1" ais bis cis \clef treble dis e_1 fis^\markup \fontsize #-3 \bold "(1)"_\markup \fingerRows "" "1" gis^1_1 ais bis
    \bar "|"
    \break
    cis^4_\markup \fingerRows "" "4" b^3_\markup \fingerRows "" "3" a gis^3_\markup \fingerRows "" "3" fis_3 e dis^\markup \fontsize #-3 \bold \center-column { "A" "4" }_\markup \fingerRows "" "3" \clef alto cis^3 b^2 a^0 gis^4 fis
    \bar "|"
    e dis cis^4 b a gis fis^4 e_3 dis_\markup \fingerRows "2" "2" cis e dis
    \bar "||"
  }
}
