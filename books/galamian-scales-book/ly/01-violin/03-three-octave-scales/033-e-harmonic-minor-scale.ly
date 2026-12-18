\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key e \minor

    e,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } g fis e fis g a b c dis^\markup \fontsize #-3 \bold "(4)" e^1 fis
    \bar "|"
    g_1 a b c dis^\markup \fontsize #-3 \bold "(4)" \ottava #1 e^1 fis_1 g a^1_1 b c dis
    \bar "|"
    \break
    e^4_4 dis^4_4 c b a g^3_4 fis e \ottava #0 dis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } c^\markup \fontsize #-3 \bold \groupFinger "2)"_2 b a
    \bar "|"
    g fis e dis^\markup \fontsize #-3 \bold \center-column { \groupFinger "(4" "3" } c^\markup \fontsize #-3 \bold \groupFinger "2)" b a g fis e g fis
    \bar "||"
  }
}
