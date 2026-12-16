\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e, {
    \stemlessScales
    \clef bass
    \key e \minor

    e4^1 g^4 fis^3 e fis g^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } a^1 b c dis^1_1 e_2 fis_1
    \bar "|"
    g^1_2 a_4 b_1 c^1_3 \clef treble dis^3_1 e^4_2 fis^1_1 g_2 a^1_3 b_1 c^1_2 dis^2_1
    \bar "|"
    \break
    e^3_2 dis c_2 b^2 a_3 g^2 fis e^4_2 dis^3 \clef bass c^1_2 b^4_1 a_4
    \bar "|"
    g_2 fis^4_1 e^2_2 dis^1 c^4 b a g^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } fis^3 e^1 g fis
    \bar "||"
  }
}
