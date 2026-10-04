\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g, {
    \stemlessScales
    \clef bass
    \key g \minor

    g4 bes a g a bes c d e! fis g a
    \bar "|"
    \clef treble
    bes c d e! fis g a bes c d e! fis
    \bar "|"
    \break
    g f ees d c bes a g f ees d c
    \bar "|"
    \clef bass
    bes a g f ees d c bes a g bes a
    \bar "||"
  }
}
