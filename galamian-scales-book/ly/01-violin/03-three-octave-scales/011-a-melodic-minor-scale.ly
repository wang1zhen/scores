\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key a \minor

    a,4 c b a b c d e fis gis a b
    \bar "|"
    c d_1 e^\markup \fontsize #-3 \bold \center-column { "(0)" "1" } fis gis a b^\markup \fontsize #-3 \bold "(1)" c_1 \ottava #1 d e^1_1 fis gis
    \bar "|"
    \break
    a g f e^3 d_4 \ottava #0 c b^\markup \fontsize #-3 \bold \center-column { "E" "4" } a g f e d
    \bar "|"
    c_2 b a g f e d c b a c b
    \bar "||"
  }
}
