\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis, {
    \stemlessScales
    \clef bass
    \key fis \minor

    fis4^1 a^4 gis^3 fis gis a b^1 cis dis eis^1 fis gis
    \bar "|"
    a^0 b^1 cis^3 \clef treble dis^1 eis fis gis^1 a b^1 cis dis^1 eis
    \bar "|"
    \break
    fis^3 e d cis^2 b a^2 gis fis^4 e d \clef bass cis^3 b
    \bar "|"
    a^0 gis^4 fis e d^4 cis b a^4 gis fis a gis
    \bar "||"
  }
}
