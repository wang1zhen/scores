\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes, {
    \stemlessScales
    \clef bass
    \key bes \major

    bes4^1 d^4 c^2 bes c d^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } ees^1 f g a^0 bes^1 c^2
    \bar "|"
    \clef treble d^1 ees f g^1 a bes c^1 d ees^1 f g^1 a
    \bar "|"
    \break
    bes^3 a g f^2 ees d^2 c bes^3 a g f^4 ees
    \bar "|"
    \clef bass d c^2 bes a^0 g^4 f ees d^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } c^2 bes^1 d c
    \bar "||"
  }
}
