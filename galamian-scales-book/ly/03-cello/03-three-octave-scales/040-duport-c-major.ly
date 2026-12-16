\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c, {
    \stemlessScales
    \clef bass
    \key c \major

    c4^0_0 e^3_3 d^1_1 c^0_0 d^1 e^3 f^1_1 g^2 a^4 b^1_1 c^2 d^4
    \bar "|"
    e^1_1 f^2 g^4 a^1_1 b^3 c^4_4 \clef treble d^1_1 e^2_2 f^1_3 g^2_\markup \fontsize #-3 \bold \center-column { \musicglyph "scripts.thumb" "I" } a^1_1 b^2_2
    \bar "|"
    \break
    c^3_3 b^2_2 a^1_1 g^2_\markup \fontsize #-3 \bold \musicglyph "scripts.thumb" f^1_\markup \fontsize #-3 \bold \center-column { "3" "II" } e^2_2 d^1_1 \clef bass c^4_4 b^3 a^1 g^4_4 f^2
    \bar "|"
    e^1 d^4_4 c^2 b^1 a^4_4 g^2 f^1 e^3_3 d^1 c^0 e^3 d^1
    \bar "||"
  }
}
