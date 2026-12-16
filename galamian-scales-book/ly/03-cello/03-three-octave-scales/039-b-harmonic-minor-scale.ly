\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b, {
    \stemlessScales
    \clef bass
    \key b \minor

    b4^1 d^4 cis^3 b cis d^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } e^1 fis g ais^1_\markup \fontsize #-3 \bold \center-column { "1" "I" } b cis^4_1
    \bar "|"
    \clef treble d^1_2 e fis^4_1 g^1 ais^2_1 b^3 cis^1_1 d e^1 fis_1 g^1 ais^2_1
    \bar "|"
    \break
    b^3_2 ais g_2 fis^2 e_3 d^2 cis b^3_2 ais^2 g^1_2 fis^4_1 e_4
    \bar "|"
    \clef bass d_2 cis^4 b_2 ais g^4_4 fis e d^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } cis^3 b^1 d cis
    \bar "||"
  }
}
