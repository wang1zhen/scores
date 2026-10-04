\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key f \minor

    f,4 aes g f g aes bes c d e f g
    \bar "|"
    aes bes c d e f g aes bes c d e
    \bar "|"
    \break
    f ees des c bes aes g f ees des c bes
    \bar "|"
    aes g f ees des c bes aes g f aes g
    \bar "||"
  }
}
