\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key d \minor

    d,4 f e d e f g a bes cis d e
    \bar "|"
    f g a bes cis d e f g a bes cis
    \bar "|"
    \break
    d cis bes a g f e d cis bes a g
    \bar "|"
    f e d cis bes a g f e d f e
    \bar "||"
  }
}
