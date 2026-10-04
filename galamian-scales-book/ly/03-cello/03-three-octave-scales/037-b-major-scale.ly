\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b, {
    \stemlessScales
    \clef bass
    \key b \major

    b4 dis cis b cis dis e fis gis ais b cis
    \bar "|"
    \clef treble
    dis e fis gis ais b cis dis e fis gis ais
    \bar "|"
    \break
    b ais gis fis e dis cis b ais gis fis e
    \bar "|"
    \clef bass
    dis cis b ais gis fis e dis cis b dis cis
    \bar "||"
  }
}
