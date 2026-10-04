\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes, {
    \stemlessScales
    \clef bass
    \key bes \major

    bes4 d c bes c d ees f g a bes c
    \bar "|"
    \clef treble
    d ees f g a bes c d ees f g a
    \bar "|"
    \break
    bes a g f ees d c bes a g f ees
    \bar "|"
    \clef bass
    d c bes a g f ees d c bes d c
    \bar "||"
  }
}
