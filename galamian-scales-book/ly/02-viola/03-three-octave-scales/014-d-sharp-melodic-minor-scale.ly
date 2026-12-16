\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative dis {
    \stemlessScales
    \clef alto
    \key dis \minor

    dis4^1_\markup \fontsize #-3 \bold \underline "2" fis eis dis eis fis gis ais bis cisis dis eis
    \bar "|"
    fis_\markup \fontsize #-3 \bold \underline "1" gis ais^\markup \fontsize #-3 \bold \center-column { "(4)" "1" }_\markup \fontsize #-3 \bold \center-column { "1" \underline "(3)" } bis cisis \clef treble dis eis^\markup \fontsize #-3 \bold "(1)"_\markup \fontsize #-3 \bold \underline "(1" fis gis^1_\markup \fontsize #-3 \bold \underline "1)" ais_1 bis cisis
    \bar "|"
    \break
    dis cis b ais^\markup \fontsize #-3 \bold \underline "3"_1 gis_4 fis eis^\markup \fontsize #-3 \bold \center-column { "A" "4" }_\markup \fontsize #-3 \bold \underline "(3)" dis \clef alto cis b ais gis
    \bar "|"
    fis_3 eis_\markup \fontsize #-3 \bold \underline "(2)" dis cis b ais gis fis eis dis fis eis
    \bar "||"
  }
}
