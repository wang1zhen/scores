\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key cis \minor

    cis,4 e dis cis dis e fis gis a bis cis dis
    \bar "|"
    e fis gis a bis cis dis e fis gis a bis
    \bar "|"
    \break
    cis bis a gis fis e dis cis bis a gis fis
    \bar "|"
    e dis cis bis a gis fis e dis cis e dis
    \bar "||"
  }
}
