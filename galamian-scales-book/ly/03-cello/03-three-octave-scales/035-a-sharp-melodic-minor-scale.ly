\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ais, {
    \stemlessScales
    \clef bass
    \key ais \minor

    ais4^1 cis^4 bis^3 ais bis cis dis^1 eis fisis gisis^1_0 ais_1 bis_\markup \fontsize #-3 \bold \center-column { "2" "(3)" }
    \bar "|"
    \clef treble cis^1_1 dis_2 eis_4 fisis^1 gisis ais bis^1 cis dis^1 eis fisis^1 gisis
    \bar "|"
    \break
    ais^3 gis fis eis^2 dis cis^2 bis ais^3 gis fis eis^4 dis
    \bar "|"
    \clef bass cis bis^4 ais gis fis^4 eis dis cis^4 bis ais cis bis
    \bar "||"
  }
}
