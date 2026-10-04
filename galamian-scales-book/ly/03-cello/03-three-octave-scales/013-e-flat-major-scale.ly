\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees, {
    \stemlessScales
    \clef bass
    \key ees \major

    ees4 g f ees f g aes bes c d ees f
    \bar "|"
    \clef treble
    g aes bes c d ees f g aes bes c d
    \bar "|"
    \break
    ees d c bes aes g f ees d c bes aes
    \bar "|"
    \clef bass
    g f ees d c bes aes g f ees g f
    \bar "||"
  }
}
