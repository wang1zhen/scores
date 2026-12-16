\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative dis {
    \stemlessScales
    \clef alto
    \key dis \minor

    dis4^1_2 fis eis dis eis fis gis ais b^1_1 cisis dis eis
    \bar "|"
    fis gis ais^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } b_1 cisis \clef treble dis eis^\markup \fontsize #-3 \bold "(1)" fis gis^1 ais_1 b cisis
    \bar "|"
    \break
    dis^4_4 cisis^4 b ais gis_4 fis^4 eis dis \clef alto cisis b ais gis
    \bar "|"
    fis_3 eis dis cisis b ais^1 gis fis eis dis fis eis
    \bar "||"
  }
}
