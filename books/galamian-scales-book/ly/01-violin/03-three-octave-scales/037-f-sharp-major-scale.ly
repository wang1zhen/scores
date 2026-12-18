\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key fis \major

    fis,4^1_2 ais gis fis gis ais b cis dis_1 eis fis^1 gis
    \bar "|"
    ais b cis_1 \ottava #1 dis eis_1 fis^1 gis_1 ais b^1_1 cis dis eis
    \bar "|"
    \break
    fis^4_4 eis^4_4 dis cis b ais^3_3 gis fis eis^3_4 dis \ottava #0 cis b
    \bar "|"
    ais_3 gis fis eis^3 dis cis b ais gis fis ais gis
    \bar "||"
  }
}
