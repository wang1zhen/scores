\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative dis, {
    \stemlessScales
    \clef bass
    \key dis \minor

    dis4^1 fis^4 eis^3 dis eis fis gis^1 ais^3 b cisis^1_0 dis^2_1 eis^4_3
    \bar "|"
    fis^1_4 gis_1 ais_3 b^1_4 cisis^3_1 \clef treble dis eis^1_1 fis_2 gis^1_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } ais_1 b^1 cisis^2_1
    \bar "|"
    \break
    dis^3_2 cisis b_2 ais^2 gis_4 fis^2 eis dis^4_2 \clef bass cisis^3_1 b_4 ais^4_3 gis
    \bar "|"
    fis_4 eis^3_3 dis^1 cisis^0 b^4 ais gis fis^4 eis dis fis eis
    \bar "||"
  }
}
