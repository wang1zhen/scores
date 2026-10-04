\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ais \minor

    ais,4 cis bis ais bis cis dis eis fis gisis ais bis
    \bar "|"
    cis dis eis fis gisis ais bis cis dis eis fis gisis
    \bar "|"
    \break
    ais gisis fis eis dis cis bis ais gisis fis eis dis
    \bar "|"
    cis bis ais gisis fis eis dis cis bis ais cis bis
    \bar "||"
  }
}
