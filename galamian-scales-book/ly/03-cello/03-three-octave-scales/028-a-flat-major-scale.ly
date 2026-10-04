\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative aes, {
    \stemlessScales
    \clef bass
    \key aes \major

    aes4 c bes aes bes c des ees f g aes bes
    \bar "|"
    \clef treble
    c des ees f g aes bes c des ees f g
    \bar "|"
    \break
    aes g f ees des c bes aes g f ees des
    \bar "|"
    \clef bass
    c bes aes g f ees des c bes aes c bes
    \bar "||"
  }
}
