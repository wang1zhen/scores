\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key a \major

    a,4 cis b a b cis d e fis gis a b
    \bar "|"
    cis d e fis gis a b cis d e fis gis
    \bar "|"
    \break
    a gis fis e d cis b a gis fis e d
    \bar "|"
    cis b a gis fis e d cis b a cis b
    \bar "||"
  }
}
