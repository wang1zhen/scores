\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g, {
    \stemlessScales
    \clef bass
    \key g \major

    g4 b a g a b c d e fis g a
    \bar "|"
    \clef treble
    b c d e fis g a b c d e fis
    \bar "|"
    \break
    g fis e d c b a g fis e d c
    \bar "|"
    \clef bass
    b a g fis e d c b a g b a
    \bar "||"
  }
}
