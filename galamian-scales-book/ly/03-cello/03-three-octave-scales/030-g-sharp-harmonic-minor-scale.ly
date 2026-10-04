\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis, {
    \stemlessScales
    \clef bass
    \key gis \minor

    gis4 b ais gis ais b cis dis e! fisis gis ais
    \bar "|"
    \clef treble
    b cis dis e! fisis gis ais b cis dis e! fisis
    \bar "|"
    \break
    gis fisis e! dis cis b ais gis fisis e! dis cis
    \bar "|"
    \clef bass
    b ais gis fisis e! dis cis b ais gis b ais
    \bar "||"
  }
}
