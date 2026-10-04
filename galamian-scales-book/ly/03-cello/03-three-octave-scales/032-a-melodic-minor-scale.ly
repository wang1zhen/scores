\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a, {
    \stemlessScales
    \clef bass
    \key a \minor

    a4 c b a b c d e fis gis a b
    \bar "|"
    \clef treble
    c d e fis gis a b c d e fis gis
    \bar "|"
    \break
    a g f e d c b a g f e d
    \bar "|"
    \clef bass
    c b a g f e d c b a c b
    \bar "||"
  }
}
