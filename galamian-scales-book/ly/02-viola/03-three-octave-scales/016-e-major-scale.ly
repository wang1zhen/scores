\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e {
    \stemlessScales
    \clef alto
    \key e \major

    e4 gis fis e fis gis a b cis dis e fis
    \bar "|"
    gis a b cis dis e \clef treble fis gis a b cis dis
    \bar "|"
    \break
    e dis cis b a gis fis \clef alto e dis cis b a
    \bar "|"
    gis fis e dis cis b a gis fis e gis fis
    \bar "||"
  }
}
