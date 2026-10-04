\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key bes \major

    bes,4 d c bes c d ees f g a bes c
    \bar "|"
    d ees f g a bes c d ees f g a
    \bar "|"
    \break
    bes a g f ees d c bes a g f ees
    \bar "|"
    d c bes a g f ees d c bes d c
    \bar "||"
  }
}
