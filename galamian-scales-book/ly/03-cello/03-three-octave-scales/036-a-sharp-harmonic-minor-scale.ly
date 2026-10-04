\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ais, {
    \stemlessScales
    \clef bass
    \key ais \minor

    ais4 cis bis ais bis cis dis eis fis gisis ais bis
    \bar "|"
    \clef treble
    cis dis eis fis gisis ais bis cis dis eis fis gisis
    \bar "|"
    \break
    ais gisis fis eis dis cis bis ais gisis fis eis dis
    \bar "|"
    \clef bass
    cis bis ais gisis fis eis dis cis bis ais cis bis
    \bar "||"
  }
}
