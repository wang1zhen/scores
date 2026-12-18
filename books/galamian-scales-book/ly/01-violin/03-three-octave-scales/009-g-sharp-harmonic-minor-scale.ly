\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key gis \minor

    gis,4 b^3_3 ais gis ais b cis dis e!^1_2 fisis gis ais
    \bar "|"
    b cis dis^1_1 e! fisis gis ais b cis^1 dis_1 e! fisis
    \bar "|"
    \break
    gis^4 fisis^4 e! dis cis_3 b^\markup \fontsize #-3 \bold \center-column { "E" "4" } ais gis fisis e! dis cis
    \bar "|"
    b ais gis fisis_3 e!_2 dis^1 cis^4 b ais gis b ais
    \bar "||"
  }
}
