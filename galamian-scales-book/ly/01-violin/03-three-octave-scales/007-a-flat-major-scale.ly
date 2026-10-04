\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key aes \major

    aes,4 c bes aes bes c des ees f g aes bes
    \bar "|"
    c des ees f g aes bes c des ees f g
    \bar "|"
    \break
    aes g f ees des c bes aes g f ees des
    \bar "|"
    c bes aes g f ees des c bes aes c bes
    \bar "||"
  }
}
