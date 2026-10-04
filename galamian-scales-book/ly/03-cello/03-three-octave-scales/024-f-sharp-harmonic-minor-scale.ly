\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis, {
    \stemlessScales
    \clef bass
    \key fis \minor

    fis4 a gis fis gis a b cis d eis fis gis
    \bar "|"
    \clef treble
    a b cis d eis fis gis a b cis d eis
    \bar "|"
    \break
    fis eis d cis b a gis fis eis d cis b
    \bar "|"
    \clef bass
    a gis fis eis d cis b a gis fis a gis
    \bar "||"
  }
}
