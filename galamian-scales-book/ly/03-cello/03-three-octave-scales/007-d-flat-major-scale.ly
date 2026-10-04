\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative des, {
    \stemlessScales
    \clef bass
    \key des \major

    des4 f ees des ees f ges aes bes c des ees
    \bar "|"
    \clef treble
    f ges aes bes c des ees f ges aes bes c
    \bar "|"
    \break
    des c bes aes ges f ees des c bes aes ges
    \bar "|"
    \clef bass
    f ees des c bes aes ges f ees des f ees
    \bar "||"
  }
}
