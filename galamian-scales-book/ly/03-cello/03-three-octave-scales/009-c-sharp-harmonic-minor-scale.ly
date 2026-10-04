\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis, {
    \stemlessScales
    \clef bass
    \key cis \minor

    cis4 e dis cis dis e fis gis a bis cis dis
    \bar "|"
    \clef treble
    e fis gis a bis cis dis e fis gis a bis
    \bar "|"
    \break
    cis bis a gis fis e dis cis bis a gis fis
    \bar "|"
    \clef bass
    e dis cis bis a gis fis e dis cis e dis
    \bar "||"
  }
}
