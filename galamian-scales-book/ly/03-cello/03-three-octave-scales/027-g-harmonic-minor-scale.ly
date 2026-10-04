\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g, {
    \stemlessScales
    \clef bass
    \key g \minor

    g4 bes a g a bes c d ees fis g a
    \bar "|"
    \clef treble
    bes c d ees fis g a bes c d ees fis
    \bar "|"
    \break
    g fis ees d c bes a g fis ees d c
    \bar "|"
    \clef bass
    bes a g fis ees d c bes a g bes a
    \bar "||"
  }
}
