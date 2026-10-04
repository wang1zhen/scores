\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key g \minor

    g,4 bes a g a bes c d e! fis g a
    \bar "|"
    bes c d e! fis g a bes c d e! fis
    \bar "|"
    \break
    g f ees d c bes a g f ees d c
    \bar "|"
    bes a g f ees d c bes a g bes a
    \bar "||"
  }
}
