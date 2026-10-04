\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key ees \major

    ees,4 g f ees f g aes bes c d ees f
    \bar "|"
    g aes bes c d ees f g aes bes c d
    \bar "|"
    \break
    ees d c bes aes g f ees d c bes aes
    \bar "|"
    g f ees d c bes aes g f ees g f
    \bar "||"
  }
}
