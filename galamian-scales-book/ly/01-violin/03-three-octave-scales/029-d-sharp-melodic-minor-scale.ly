\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key dis \minor

    dis,4 fis eis dis eis fis gis ais bis cisis dis eis
    \bar "|"
    fis gis ais bis cisis dis eis fis gis ais bis cisis
    \bar "|"
    \break
    dis cis b ais gis fis eis dis cis b ais gis
    \bar "|"
    fis eis dis cis b ais gis fis eis dis fis eis
    \bar "||"
  }
}
