\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \major

    b4^1_\markup \fingerRows "2 G" "2 C" dis cis b cis dis e fis gis_1 ais b^1_\markup \fingerRows "" "1" cis
    \bar "|"
    \clef treble dis_\markup \fingerRows "" "1 D" e fis_\markup \fingerRows "1" "3" gis ais b^1 cis_\markup \fingerRows "" "1" dis e^1_\markup \fingerRows "" "1" fis gis ais
    \bar "|"
    \break
    b^4_\markup \fingerRows "4" "4" ais^4_\markup \fingerRows "4" "4" gis fis e dis^3_\markup \fingerRows "3" "3" cis b ais^3_\markup \fingerRows "4 A" "3" gis fis e^\markup \fontsize #-3 \bold \center-column { "D" "4" }_\markup \fingerRows "" "4 D R"
    \bar "|"
    \clef alto dis_3 cis b ais^3 gis fis e dis cis_\markup \fingerRows "" "2 C" b dis cis
    \bar "||"
  }
}
