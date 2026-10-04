\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees {
    \stemlessScales
    \clef alto
    \key ees \major

    ees4 g f ees f g aes bes c d ees f
    \bar "|"
    g aes bes c d ees \clef treble f g aes bes c d
    \bar "|"
    \break
    ees d c bes aes g f \clef alto ees d c bes aes
    \bar "|"
    g f ees d c bes aes g f ees g f
    \bar "||"
  }
}
