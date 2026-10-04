\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis {
    \stemlessScales
    \clef alto
    \key fis \major

    fis4 ais gis fis gis ais b cis dis eis fis gis
    \bar "|"
    ais b cis dis \clef treble eis fis gis ais b cis dis eis
    \bar "|"
    \break
    fis eis dis cis b ais gis fis eis \clef alto dis cis b
    \bar "|"
    ais gis fis eis dis cis b ais gis fis ais gis
    \bar "||"
  }
}
