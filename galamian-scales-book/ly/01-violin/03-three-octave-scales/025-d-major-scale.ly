\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key d \major

    d,4 fis e d e fis g a b cis d e
    \bar "|"
    fis g a b cis d e fis g a b cis
    \bar "|"
    \break
    d cis b a g fis e d cis b a g
    \bar "|"
    fis e d cis b a g fis e d fis e
    \bar "||"
  }
}
