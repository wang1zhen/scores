\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key g \minor

    g,4 bes a g a bes c d ees fis g a
    \bar "|"
    bes c d ees fis g a bes c d ees fis
    \bar "|"
    \break
    g fis ees d c bes a g fis ees d c
    \bar "|"
    bes a g fis ees d c bes a g bes a
    \bar "||"
  }
}
