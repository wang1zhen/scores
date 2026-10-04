\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c, {
    \stemlessScales
    \clef bass
    \key c \minor

    c4 ees d c d ees f g a b c d
    \bar "|"
    \clef treble
    ees f g a b c d ees f g a b
    \bar "|"
    \break
    c bes aes g f ees d c bes aes g f
    \bar "|"
    \clef bass
    ees d c bes aes g f ees d c ees d
    \bar "||"
  }
}
