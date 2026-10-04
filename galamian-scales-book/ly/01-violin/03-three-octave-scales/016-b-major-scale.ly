\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key b \major

    b,4 dis cis b cis dis e fis gis ais b cis
    \bar "|"
    dis e fis gis ais b cis dis e fis gis ais
    \bar "|"
    \break
    b ais gis fis e dis cis b ais gis fis e
    \bar "|"
    dis cis b ais gis fis e dis cis b dis cis
    \bar "||"
  }
}
