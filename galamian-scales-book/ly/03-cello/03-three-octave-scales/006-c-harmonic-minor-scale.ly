\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c, {
    \stemlessScales
    \clef bass
    \key c \minor

    c4 ees d c d ees f g aes b c d
    \bar "|"
    \clef treble
    ees f g aes b c d ees f g aes b
    \bar "|"
    \break
    c b aes g f ees d c b aes g f
    \bar "|"
    \clef bass
    ees d c b aes g f ees d c ees d
    \bar "||"
  }
}
