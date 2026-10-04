\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a, {
    \stemlessScales
    \clef bass
    \key a \minor

    a4 c b a b c d e f gis a b
    \bar "|"
    \clef treble
    c d e f gis a b c d e f gis
    \bar "|"
    \break
    a gis f e d c b a gis f e d
    \bar "|"
    \clef bass
    c b a gis f e d c b a c b
    \bar "||"
  }
}
