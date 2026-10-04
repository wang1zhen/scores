\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key c \minor

    c,4 ees d c d ees f g aes b c d
    \bar "|"
    ees f g aes b c d ees f g aes b
    \bar "|"
    \break
    c b aes g f ees d c b aes g f
    \bar "|"
    ees d c b aes g f ees d c ees d
    \bar "||"
  }
}
