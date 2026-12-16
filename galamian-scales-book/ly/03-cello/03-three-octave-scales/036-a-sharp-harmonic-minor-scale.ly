\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ais, {
    \stemlessScales
    \clef bass
    \key ais \minor

    ais4^1 cis^4 bis^3 ais bis cis dis^1 eis fis gisis^1_0 ais_1 bis^4_3
    \bar "|"
    \clef treble cis^1_4 dis_1 eis^4 fis^1_4 gisis^2_1 ais^3_2 bis^1_1 cis dis^1 eis_1 fis^1 gisis^2_1
    \bar "|"
    \break
    ais^3_2 gisis fis_2 eis^2 dis_3 cis^2 bis ais^3_2 gisis^2 fis_4 eis^4 dis
    \bar "|"
    \clef bass cis_4 bis^4 ais gisis^1_0 fis^4_4 eis dis cis^4 bis ais cis bis
    \bar "||"
  }
}
