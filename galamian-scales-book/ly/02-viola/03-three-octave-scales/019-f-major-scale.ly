\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f {
    \stemlessScales
    \clef alto
    \key f \major

    f4 a g f g a bes c d e f g
    \bar "|"
    a bes c d e \clef treble f g a bes c d e
    \bar "|"
    \break
    f e d c bes a g f \clef alto e d c bes
    \bar "|"
    a g f e d c bes a g f a g
    \bar "||"
  }
}
