\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key b \minor

    b,4 d cis b cis d e fis g ais b cis
    \bar "|"
    d e fis g ais b cis d e fis g ais
    \bar "|"
    \break
    b ais g fis e d cis b ais g fis e
    \bar "|"
    d cis b ais g fis e d cis b d cis
    \bar "||"
  }
}
