\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key d \minor

    d,4 f e d e f g a b cis d e
    \bar "|"
    f g a b cis d e f g a b cis
    \bar "|"
    \break
    d c bes a g f e d c bes a g
    \bar "|"
    f e d c bes a g f e d f e
    \bar "||"
  }
}
