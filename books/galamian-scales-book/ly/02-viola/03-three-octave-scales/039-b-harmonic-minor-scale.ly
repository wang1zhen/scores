\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \minor

    b4^1_2 d cis b cis d e fis g_1 ais^\markup \fontsize #-3 \bold "(4)" b^1_1 cis
    \bar "|"
    \clef treble d e fis g ais^\markup \fontsize #-3 \bold "(4)"_1 b^1 cis_1 d e^1_1 fis g ais
    \bar "|"
    \break
    b^4_4 ais^4_4 g fis e d^3_4 cis b ais^\markup \fontsize #-3 \bold \center-column { "(4)" "3" } g^\markup \fontsize #-3 \bold "(2)"_4 fis e
    \bar "|"
    \clef alto d cis_2 b ais^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } g^\markup \fontsize #-3 \bold \groupFinger "2)" fis e d cis b d cis
    \bar "||"
  }
}
