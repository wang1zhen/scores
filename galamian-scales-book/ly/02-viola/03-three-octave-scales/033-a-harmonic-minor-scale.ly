\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a {
    \stemlessScales
    \clef alto
    \key a \minor

    a4 c b a b c d e f gis a b
    \bar "|"
    c d e \clef treble f gis a b c d e f gis
    \bar "|"
    \break
    a gis f e d c b a gis f \clef alto e d
    \bar "|"
    c b a gis f e d c b a c b
    \bar "||"
  }
}
