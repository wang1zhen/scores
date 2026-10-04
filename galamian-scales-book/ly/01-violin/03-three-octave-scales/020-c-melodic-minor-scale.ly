\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key c \minor

    c,4 ees d c d ees f g a b c d
    \bar "|"
    ees f g a b c d ees f g a b
    \bar "|"
    \break
    c bes aes g f ees d c bes aes g f
    \bar "|"
    ees d c bes aes g f ees d c ees d
    \bar "||"
  }
}
