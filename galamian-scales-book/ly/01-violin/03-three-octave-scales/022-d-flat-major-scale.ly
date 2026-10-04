\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key des \major

    des,4 f ees des ees f ges aes bes c des ees
    \bar "|"
    f ges aes bes c des ees f ges aes bes c
    \bar "|"
    \break
    des c bes aes ges f ees des c bes aes ges
    \bar "|"
    f ees des c bes aes ges f ees des f ees
    \bar "||"
  }
}
