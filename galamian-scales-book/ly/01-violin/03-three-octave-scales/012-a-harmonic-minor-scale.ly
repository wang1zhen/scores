\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key a \minor

    a,4 c b a b c d e f gis a b
    \bar "|"
    c d e f gis a b c d e f gis
    \bar "|"
    \break
    a gis f e d c b a gis f e d
    \bar "|"
    c b a gis f e d c b a c b
    \bar "||"
  }
}
