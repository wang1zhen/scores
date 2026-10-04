\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key dis \minor

    dis,4 fis eis dis eis fis gis ais b cisis dis eis
    \bar "|"
    fis gis ais b cisis dis eis fis gis ais b cisis
    \bar "|"
    \break
    dis cisis b ais gis fis eis dis cisis b ais gis
    \bar "|"
    fis eis dis cisis b ais gis fis eis dis fis eis
    \bar "||"
  }
}
