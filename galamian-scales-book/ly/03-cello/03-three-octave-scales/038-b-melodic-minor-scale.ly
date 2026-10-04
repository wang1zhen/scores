\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b, {
    \stemlessScales
    \clef bass
    \key b \minor

    b4 d cis b cis d e fis gis ais b cis
    \bar "|"
    \clef treble
    d e fis gis ais b cis d e fis gis ais
    \bar "|"
    \break
    b a g fis e d cis b a g fis e
    \bar "|"
    \clef bass
    d cis b a g fis e d cis b d cis
    \bar "||"
  }
}
