\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ais {
    \stemlessScales
    \clef alto
    \key ais \minor

    ais4 cis bis ais bis cis dis eis fis gisis ais bis
    \bar "|"
    cis dis \clef treble eis fis gisis ais bis cis dis eis fis gisis
    \bar "|"
    \break
    ais gisis fis eis dis cis bis ais gisis fis eis \clef alto dis
    \bar "|"
    cis bis ais gisis fis eis dis cis bis ais cis bis
    \bar "||"
  }
}
