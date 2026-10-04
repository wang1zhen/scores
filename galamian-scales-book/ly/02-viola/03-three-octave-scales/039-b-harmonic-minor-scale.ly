\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \minor

    b4 d cis b cis d e fis g ais b cis
    \bar "|"
    d e \clef treble fis g ais b cis d e fis g ais
    \bar "|"
    \break
    b ais g fis e d cis b ais g fis \clef alto e
    \bar "|"
    d cis b ais g fis e d cis b d cis
    \bar "||"
  }
}
