\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key fis \minor

    fis,4 a gis fis gis a b cis dis eis fis gis
    \bar "|"
    a b cis dis eis fis gis a b cis dis eis
    \bar "|"
    \break
    fis e d cis b a gis fis e d cis b
    \bar "|"
    a gis fis e d cis b a gis fis a gis
    \bar "||"
  }
}
