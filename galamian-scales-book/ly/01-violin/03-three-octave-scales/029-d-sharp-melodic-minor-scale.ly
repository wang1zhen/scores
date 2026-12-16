\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key dis \minor

    dis,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } fis eis dis eis fis gis ais bis cisis dis^1 eis
    \bar "|"
    fis gis ais bis cisis \ottava #1 dis^1_1 eis fis gis^1_1 ais bis cisis
    \bar "|"
    \break
    dis^4_4 cis^3_3 b ais^3 gis_3 fis eis^3 dis_4 \ottava #0 cis b^3 ais gis
    \bar "|"
    fis eis dis cis b ais gis fis eis^2 dis fis eis
    \bar "||"
  }
}
