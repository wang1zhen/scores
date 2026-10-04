\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative des {
    \stemlessScales
    \clef alto
    \key des \major

    des4 f ees des ees f ges aes bes c des ees
    \bar "|"
    f ges aes bes c des ees \clef treble f ges aes bes c
    \bar "|"
    \break
    des c bes aes ges f \clef alto ees des c bes aes ges
    \bar "|"
    f ees des c bes aes ges f ees des f ees
    \bar "||"
  }
}
