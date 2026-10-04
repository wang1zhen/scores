\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b, {
    \stemlessScales
    \clef bass
    \key b \minor

    b4 d cis b cis d e fis g ais b cis
    \bar "|"
    \clef treble
    d e fis g ais b cis d e fis g ais
    \bar "|"
    \break
    b ais g fis e d cis b ais g fis e
    \bar "|"
    \clef bass
    d cis b ais g fis e d cis b d cis
    \bar "||"
  }
}
