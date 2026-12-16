\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key a \minor

    a,4 c b a b c d e f^1 gis_4 a_0 b
    \bar "|"
    c d e^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_1 f gis a b^\markup \fontsize #-3 \bold "(1)" c \ottava #1 d^1 e_1 f gis
    \bar "|"
    \break
    a^4 gis^4 f e d_4 \ottava #0 c^4 b a gis_2 f e d
    \bar "|"
    c b a_0 gis_4 f_2 e^1 d c b a c b
    \bar "||"
  }
}
