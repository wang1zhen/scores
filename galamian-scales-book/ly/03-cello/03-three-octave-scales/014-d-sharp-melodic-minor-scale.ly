\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative dis, {
    \stemlessScales
    \clef bass
    \key dis \minor

    dis4^1 fis^4 eis^3 dis eis fis gis^1 ais bis cisis^1_0 dis^2_1 eis^4_2
    \bar "|"
    fis^1_1 gis ais bis^1 cisis^3 \clef treble dis eis^1 fis gis^1 ais bis^1 cisis
    \bar "|"
    \break
    dis^3 cis b ais^2 gis fis^2 eis dis^4 \clef bass cis b ais^4 gis
    \bar "|"
    fis eis^4 dis cis b^4 ais gis fis^4 eis dis fis eis
    \bar "||"
  }
}
