\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key gis \minor

    gis,4 b ais gis ais b cis dis e! fisis gis ais
    \bar "|"
    b cis dis e! fisis gis ais b cis dis e! fisis
    \bar "|"
    \break
    gis fisis e! dis cis b ais gis fisis e! dis cis
    \bar "|"
    b ais gis fisis e! dis cis b ais gis b ais
    \bar "||"
  }
}
