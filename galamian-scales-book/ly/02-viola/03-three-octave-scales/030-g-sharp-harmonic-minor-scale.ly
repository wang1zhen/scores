\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis {
    \stemlessScales
    \clef alto
    \key gis \minor

    gis4 b ais gis ais b cis dis e! fisis gis ais
    \bar "|"
    b cis dis e! \clef treble fisis gis ais b cis dis e! fisis
    \bar "|"
    \break
    gis fisis e! dis cis b ais gis fisis \clef alto e! dis cis
    \bar "|"
    b ais gis fisis e! dis cis b ais gis b ais
    \bar "||"
  }
}
