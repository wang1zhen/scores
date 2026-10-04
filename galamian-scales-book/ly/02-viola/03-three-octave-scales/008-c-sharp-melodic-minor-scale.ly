\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis {
    \stemlessScales
    \clef alto
    \key cis \minor

    cis4 e dis cis dis e fis gis ais bis cis dis
    \bar "|"
    e fis gis ais bis cis dis e \clef treble fis gis ais bis
    \bar "|"
    \break
    cis b a gis fis \clef alto e dis cis b a gis fis
    \bar "|"
    e dis cis b a gis fis e dis cis e dis
    \bar "||"
  }
}
