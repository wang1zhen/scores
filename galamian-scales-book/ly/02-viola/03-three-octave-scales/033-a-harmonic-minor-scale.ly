\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a {
    \stemlessScales
    \clef alto
    \key a \minor

    a4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } c b a b c d e f gis^\markup \fontsize #-3 \bold "(4)" a^1 b
    \bar "|"
    \clef treble c_1 d e f gis^\markup \fontsize #-3 \bold "(4)" a^1 b_1 c d^1_1 e f gis
    \bar "|"
    \break
    a^4_4 gis^4_4 f e d c^3_4 b a gis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } f^\markup \fontsize #-3 \bold \groupFinger "2)"_2 e d
    \bar "|"
    \clef alto c b a gis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } f^\markup \fontsize #-3 \bold \groupFinger "2)" e d c b a c b
    \bar "||"
  }
}
