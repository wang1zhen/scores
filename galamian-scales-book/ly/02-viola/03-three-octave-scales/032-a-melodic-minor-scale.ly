\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a {
    \stemlessScales
    \clef alto
    \key a \minor

    a4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { \underline "2" "C" } c b a b c d e fis gis a^1 b
    \bar "|"
    \clef treble c_\markup \fontsize #-3 \bold \center-column { \underline "(1)" "(D)" } d e fis gis a^1_1 b_\markup \fontsize #-3 \bold \underline "(1)" c d^1_\markup \fontsize #-3 \bold \underline "1" e fis gis
    \bar "|"
    \break
    a^4_\markup \fontsize #-3 \bold \underline "4" g^3_\markup \fontsize #-3 \bold \underline "3" f e^\markup \fontsize #-3 \bold \underline "3" d_3 c b^\markup \fontsize #-3 \bold \underline "3" a_4 g f^3 e d
    \bar "|"
    \clef alto c b_\markup \fontsize #-3 \bold \center-column { \underline "(2)" \circle "R" } a g f e d c b^2 a c b
    \bar "||"
  }
}
