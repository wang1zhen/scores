\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d, {
    \stemlessScales
    \clef bass
    \key d \major

    d4 fis e d e fis g a b cis d e
    \bar "|"
    \clef treble
    fis g a b cis d e fis g a b cis
    \bar "|"
    \break
    d cis b a g fis e d cis b a g
    \bar "|"
    \clef bass
    fis e d cis b a g fis e d fis e
    \bar "||"
  }
}
