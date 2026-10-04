\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key f \major

    f,4 a g f g a bes c d e f g
    \bar "|"
    a bes c d e f g a bes c d e
    \bar "|"
    \break
    f e d c bes a g f e d c bes
    \bar "|"
    a g f e d c bes a g f a g
    \bar "||"
  }
}
