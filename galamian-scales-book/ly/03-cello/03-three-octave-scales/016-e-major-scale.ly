\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e, {
    \stemlessScales
    \clef bass
    \key e \major

    e4 gis fis e fis gis a b cis dis e fis
    \bar "|"
    \clef treble
    gis a b cis dis e fis gis a b cis dis
    \bar "|"
    \break
    e dis cis b a gis fis e dis cis b a
    \bar "|"
    \clef bass
    gis fis e dis cis b a gis fis e gis fis
    \bar "||"
  }
}
