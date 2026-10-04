\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \minor

    b4 d cis b cis d e fis gis ais b cis
    \bar "|"
    d e \clef treble fis gis ais b cis d e fis gis ais
    \bar "|"
    \break
    b a g fis e d cis b a g fis \clef alto e
    \bar "|"
    d cis b a g fis e d cis b d cis
    \bar "||"
  }
}
