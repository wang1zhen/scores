\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g {
    \stemlessScales
    \clef alto
    \key g \minor

    g4 bes a g a bes c d e! fis g a
    \bar "|"
    bes c d e! \clef treble fis g a bes c d e! fis
    \bar "|"
    \break
    g f ees d c bes a g f \clef alto ees d c
    \bar "|"
    bes a g f ees d c bes a g bes a
    \bar "||"
  }
}
