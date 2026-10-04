\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative dis, {
    \stemlessScales
    \clef bass
    \key dis \minor

    dis4 fis eis dis eis fis gis ais b cisis dis eis
    \bar "|"
    \clef treble
    fis gis ais b cisis dis eis fis gis ais b cisis
    \bar "|"
    \break
    dis cisis b ais gis fis eis dis cisis b ais gis
    \bar "|"
    \clef bass
    fis eis dis cisis b ais gis fis eis dis fis eis
    \bar "||"
  }
}
