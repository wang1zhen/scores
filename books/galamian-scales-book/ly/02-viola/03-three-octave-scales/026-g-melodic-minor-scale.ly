\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g {
    \stemlessScales
    \clef alto
    \key g \minor

    g4^0_\markup \fingerRows "2" "2" bes a g a bes c d e! fis g^1 a
    \bar "|"
    bes_\markup \fingerRows "" "1" c \clef treble d e! fis g^1_1 a_\markup \fingerRows "" "1" bes c^1_\markup \fingerRows "1" "1" d e! fis
    \bar "|"
    \break
    g^4_\markup \fingerRows "4" "4" f^3_\markup \fingerRows "3" "3" ees d^3_\markup \fingerRows "" "3" c_3 bes a^\markup \fontsize #-3 \bold \center-column { "A" "4" }_\markup \fingerRows "" "3" g_4 f ees d^3 \clef alto c
    \bar "|"
    bes a_\markup \fingerRows "" "2" g f ees d c bes a g bes a
    \bar "||"
  }
}
