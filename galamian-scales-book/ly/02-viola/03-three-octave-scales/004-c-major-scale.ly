\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c {
    \stemlessScales
    \clef alto
    \key c \major

    c4 e d c d e f g a b c d
    \bar "|"
    e f g a b c d e \clef treble f g a b
    \bar "|"
    \break
    c b a g f \clef alto e d c b a g f
    \bar "|"
    e d c b a g f e d c e d
    \bar "||"
  }
}
