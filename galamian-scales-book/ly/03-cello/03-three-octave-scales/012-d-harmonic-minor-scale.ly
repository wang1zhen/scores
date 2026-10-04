\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d, {
    \stemlessScales
    \clef bass
    \key d \minor

    d4 f e d e f g a bes cis d e
    \bar "|"
    \clef treble
    f g a bes cis d e f g a bes cis
    \bar "|"
    \break
    d cis bes a g f e d cis bes a g
    \bar "|"
    \clef bass
    f e d cis bes a g f e d f e
    \bar "||"
  }
}
