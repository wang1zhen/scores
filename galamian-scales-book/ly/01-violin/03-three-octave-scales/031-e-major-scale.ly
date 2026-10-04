\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key e \major

    e,4 gis fis e fis gis a b cis dis e fis
    \bar "|"
    gis a b cis dis e fis gis a b cis dis
    \bar "|"
    \break
    e dis cis b a gis fis e dis cis b a
    \bar "|"
    gis fis e dis cis b a gis fis e gis fis
    \bar "||"
  }
}
