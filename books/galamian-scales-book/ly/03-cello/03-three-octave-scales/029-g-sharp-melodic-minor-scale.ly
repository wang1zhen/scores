\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis, {
    \stemlessScales
    \clef bass
    \key gis \minor

    gis4^1 b^4 ais^3 gis ais b cis^1 dis eis fisis^1 gis ais
    \bar "|"
    b^1 cis \clef treble dis eis^1 fisis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(2" "3" } gis^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" "4" } ais^1 b cis^1 dis eis^1 fisis
    \bar "|"
    \break
    gis^3 fis e dis^2 cis b^2 ais gis^4 fis e dis^4 \clef bass cis
    \bar "|"
    b ais^4 gis fis e^4 dis cis b^4 ais gis b ais
    \bar "||"
  }
}
