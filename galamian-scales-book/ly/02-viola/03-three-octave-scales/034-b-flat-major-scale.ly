\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes {
    \stemlessScales
    \clef alto
    \key bes \major

    bes4 d c bes c d ees f g a bes c
    \bar "|"
    d ees \clef treble f g a bes c d ees f g a
    \bar "|"
    \break
    bes a g f ees d c bes a g f \clef alto ees
    \bar "|"
    d c bes a g f ees d c bes d c
    \bar "||"
  }
}
