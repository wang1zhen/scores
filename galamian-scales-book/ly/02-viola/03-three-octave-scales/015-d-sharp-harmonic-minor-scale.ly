\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative dis {
    \stemlessScales
    \clef alto
    \key dis \minor

    dis4 fis eis dis eis fis gis ais b cisis dis eis
    \bar "|"
    fis gis ais b cisis dis \clef treble eis fis gis ais b cisis
    \bar "|"
    \break
    dis cisis b ais gis fis eis \clef alto dis cisis b ais gis
    \bar "|"
    fis eis dis cisis b ais gis fis eis dis fis eis
    \bar "||"
  }
}
