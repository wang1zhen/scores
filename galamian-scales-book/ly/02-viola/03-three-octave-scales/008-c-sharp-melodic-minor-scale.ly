\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis {
    \stemlessScales
    \clef alto
    \key cis \minor

    cis4^1 e^3_3 dis cis dis e_\markup \fontsize #-3 \bold \underline "(2)" fis gis^1_\markup \fontsize #-3 \bold \underline "(4" ais^2_\markup \fontsize #-3 \bold \center-column { "2" \underline "1" } bis^3_\markup \fontsize #-3 \bold \center-column { "3" \underline "2" } cis^4_\markup \fontsize #-3 \bold \center-column { "4" \underline "3" } dis_\markup \fontsize #-3 \bold \underline "4"
    \bar "|"
    e^2_\markup \fontsize #-3 \bold \underline "1" fis_\markup \fontsize #-3 \bold \center-column { "1" \underline "2)" } gis^\markup \fontsize #-3 \bold \underline "1" ais bis cis \clef treble dis e_1 fis^\markup \fontsize #-3 \bold \underline "(1)" gis^1_1 ais bis
    \bar "|"
    \break
    cis^\markup \fontsize #-3 \bold \underline "4" b^\markup \fontsize #-3 \bold \underline "3" a gis^\markup \fontsize #-3 \bold \underline "3" fis_3 e dis^\markup \fontsize #-3 \bold \center-column { "A" "4" }_\markup \fontsize #-3 \bold \underline "(3)" \clef alto cis^3 b^2 a^0 gis^4 fis
    \bar "|"
    e dis cis^4 b a gis fis^4 e_3 dis_\markup \fontsize #-3 \bold \underline "2" cis e dis
    \bar "||"
  }
}
