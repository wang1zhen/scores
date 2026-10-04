\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key fis \major

    fis,4 ais gis fis gis ais b cis dis eis fis gis
    \bar "|"
    ais b cis dis eis fis gis ais b cis dis eis
    \bar "|"
    \break
    fis eis dis cis b ais gis fis eis dis cis b
    \bar "|"
    ais gis fis eis dis cis b ais gis fis ais gis
    \bar "||"
  }
}
