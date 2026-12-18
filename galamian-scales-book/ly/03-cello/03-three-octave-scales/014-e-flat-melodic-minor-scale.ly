\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees, {
    \stemlessScales
    \clef bass
    \key ees \minor

    ees4^1 ges^4 f^3 ees f ges aes^1 bes c d^1_0 ees^2_1 f^4_2
    \bar "|"
    ges^1_1 aes bes c^1 d^3 \clef treble ees f^1 ges aes^1 bes c^1 d
    \bar "|"
    \break
    ees^3 des ces bes^2 aes ges^2 f ees^4 \clef bass des ces bes^4 aes
    \bar "|"
    ges f^4 ees des ces^4 bes aes ges^4 f ees ges f
    \bar "||"
  }
}
