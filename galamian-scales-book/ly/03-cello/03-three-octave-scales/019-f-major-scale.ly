\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f, {
    \stemlessScales
    \clef bass
    \key f \major

    f4 a g f g a bes c d e f g
    \bar "|"
    \clef treble
    a bes c d e f g a bes c d e
    \bar "|"
    \break
    f e d c bes a g f e d c bes
    \bar "|"
    \clef bass
    a g f e d c bes a g f a g
    \bar "||"
  }
}
