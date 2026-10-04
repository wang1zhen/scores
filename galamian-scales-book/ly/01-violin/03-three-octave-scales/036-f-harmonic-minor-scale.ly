\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key f \minor

    f,4 aes g f g aes bes c des e f g
    \bar "|"
    aes bes c des e f g aes bes c des e
    \bar "|"
    \break
    f e des c bes aes g f e des c bes
    \bar "|"
    aes g f e des c bes aes g f aes g
    \bar "||"
  }
}
