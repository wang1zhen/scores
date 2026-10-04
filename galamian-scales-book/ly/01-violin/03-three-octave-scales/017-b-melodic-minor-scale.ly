\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key b \minor

    b,4 d cis b cis d e fis gis ais b cis
    \bar "|"
    d e fis gis ais b cis d e fis gis ais
    \bar "|"
    \break
    b a g fis e d cis b a g fis e
    \bar "|"
    d cis b a g fis e d cis b d cis
    \bar "||"
  }
}
