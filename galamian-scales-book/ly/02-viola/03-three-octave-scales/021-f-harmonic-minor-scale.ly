\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f {
    \stemlessScales
    \clef alto
    \key f \minor

    f4 aes g f g aes bes c des e f g
    \bar "|"
    aes bes c des e \clef treble f g aes bes c des e
    \bar "|"
    \break
    f e des c bes aes g f \clef alto e des c bes
    \bar "|"
    aes g f e des c bes aes g f aes g
    \bar "||"
  }
}
