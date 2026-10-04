\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis {
    \stemlessScales
    \clef alto
    \key fis \minor

    fis4 a gis fis gis a b cis dis eis fis gis
    \bar "|"
    a b cis dis \clef treble eis fis gis a b cis dis eis
    \bar "|"
    \break
    fis e d cis b a gis fis \clef alto e d cis b
    \bar "|"
    a gis fis e d cis b a gis fis a gis
    \bar "||"
  }
}
