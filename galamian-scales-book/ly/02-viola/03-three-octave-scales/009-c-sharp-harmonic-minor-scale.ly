\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis {
    \stemlessScales
    \clef alto
    \key cis \minor

    cis4 e dis cis dis e fis gis a bis cis dis
    \bar "|"
    e fis gis a bis cis dis e \clef treble fis gis a bis
    \bar "|"
    \break
    cis bis a gis fis \clef alto e dis cis bis a gis fis
    \bar "|"
    e dis cis bis a gis fis e dis cis e dis
    \bar "||"
  }
}
