\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ais \minor

    ais,4 cis bis ais bis cis dis eis fisis gisis ais bis
    \bar "|"
    cis dis eis fisis gisis ais bis cis dis eis fisis gisis
    \bar "|"
    \break
    ais gis fis eis dis cis bis ais gis fis eis dis
    \bar "|"
    cis bis ais gis fis eis dis cis bis ais cis bis
    \bar "||"
  }
}
