\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative aes {
    \stemlessScales
    \clef alto
    \key aes \major

    aes4 c bes aes bes c des ees f g aes bes
    \bar "|"
    c des ees \clef treble f g aes bes c des ees f g
    \bar "|"
    \break
    aes g f ees des c bes aes g f \clef alto ees des
    \bar "|"
    c bes aes g f ees des c bes aes c bes
    \bar "||"
  }
}
