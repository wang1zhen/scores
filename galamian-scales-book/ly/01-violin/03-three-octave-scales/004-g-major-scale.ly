\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key g \major

    g,4 b a g a b c d e fis g a
    \bar "|"
    b c d e fis g a b c d e fis
    \bar "|"
    \break
    g fis e d c b a g fis e d c
    \bar "|"
    b a g fis e d c b a g b a
    \bar "||"
  }
}
