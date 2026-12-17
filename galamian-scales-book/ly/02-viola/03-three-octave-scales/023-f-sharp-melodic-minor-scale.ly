\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis {
    \stemlessScales
    \clef alto
    \key fis \minor

    fis4^1_\markup \fingerRows "2" "2" a gis fis gis a b cis dis eis fis gis
    \bar "|"
    a_\markup \fingerRows "" "1" b cis^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \clef treble dis eis fis_1 gis^\markup \fontsize #-3 \bold "(1)"_\markup \fingerRows "" "1" a b_\markup \fingerRows "1" "1" cis^1 dis eis
    \bar "|"
    \break
    fis^4_\markup \fingerRows "4" "4" e^3_\markup \fingerRows "3" "3" d cis^3_\markup \fingerRows "" "3" b_3 a gis^4_\markup \fingerRows "" "3" fis_4 e d \clef alto cis b
    \bar "|"
    a gis_\markup \fingerRows "" "2" fis e d cis b a gis fis a gis
    \bar "||"
  }
}
