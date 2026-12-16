\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \major

    b4^1_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } dis cis b cis dis e fis gis_1 ais b^\markup \fontsize #-3 \bold \underline "1" cis
    \bar "|"
    \clef treble dis_\markup \fontsize #-3 \bold \center-column { \underline "(1" "(D)" } e fis_\markup \fontsize #-3 \bold \center-column { "1" \underline "3)" } gis ais b^1 cis_\markup \fontsize #-3 \bold \underline "(1" dis e^1_\markup \fontsize #-3 \bold \underline "1)" fis gis ais
    \bar "|"
    \break
    b^4_\markup \fontsize #-3 \bold \underline "4" ais^4_\markup \fontsize #-3 \bold \underline "4" gis fis e dis^3_\markup \fontsize #-3 \bold \underline "3" cis b ais^\markup \fontsize #-3 \bold \underline "3"_\markup \fontsize #-3 \bold \center-column { "4" "A" } gis fis e^\markup \fontsize #-3 \bold \center-column { "D" "4" }_\markup \fontsize #-3 \bold \center-column { \underline "(4)" "(D)" \circle "R" }
    \bar "|"
    \clef alto dis_3 cis b ais^3 gis fis e dis cis_\markup \fontsize #-3 \bold \center-column { \underline "(2)" "(C)" } b dis cis
    \bar "||"
  }
}
