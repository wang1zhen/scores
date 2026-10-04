\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative gis, {
    \stemlessScales
    \clef bass
    \key gis \minor

    gis4 b ais gis ais b cis dis eis fisis gis ais
    \bar "|"
    \clef treble
    b cis dis eis fisis gis ais b cis dis eis fisis
    \bar "|"
    \break
    gis fis e dis cis b ais gis fis e dis cis
    \bar "|"
    \clef bass
    b ais gis fis e dis cis b ais gis b ais
    \bar "||"
  }
}
