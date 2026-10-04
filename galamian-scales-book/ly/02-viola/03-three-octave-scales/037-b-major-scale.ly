\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \major

    b4 dis cis b cis dis e fis gis ais b cis
    \bar "|"
    dis e \clef treble fis gis ais b cis dis e fis gis ais
    \bar "|"
    \break
    b ais gis fis e dis cis b ais gis fis \clef alto e
    \bar "|"
    dis cis b ais gis fis e dis cis b dis cis
    \bar "||"
  }
}
