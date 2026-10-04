\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a {
    \stemlessScales
    \clef alto
    \key a \major

    a4 cis b a b cis d e fis gis a b
    \bar "|"
    cis d e \clef treble fis gis a b cis d e fis gis
    \bar "|"
    \break
    a gis fis e d cis b a gis fis \clef alto e d
    \bar "|"
    cis b a gis fis e d cis b a cis b
    \bar "||"
  }
}
