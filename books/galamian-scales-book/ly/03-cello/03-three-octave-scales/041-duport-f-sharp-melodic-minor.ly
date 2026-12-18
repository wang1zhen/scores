\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis, {
    \stemlessScales
    \clef bass
    \key fis \minor

    fis4^1_1 a^4_4 gis^3_3 fis^1_1 gis^3 a^4 b^1_1 cis^2 dis^4 eis^1_1 fis^2 gis^4
    \bar "|"
    a^1_1 b^2 cis^4 \clef treble dis^1_\markup \fontsize #-3 \bold \center-column { "1" "II" } eis^3_2 fis^4_3 gis^1_1 a^2_2 b^1_3 cis^2_\markup \fontsize #-3 \bold \center-column { \musicglyph "scripts.thumb" "I" } dis^1_1 eis^2_2
    \bar "|"
    \break
    fis^3_3 e^2_2 d^1_1 cis^2_\markup \fontsize #-3 \bold \musicglyph "scripts.thumb" b^1_\markup \fontsize #-3 \bold \center-column { "3" "II" } a^2_2 gis^1_1 fis^4_4 e^2_3 d^1_2 \clef bass cis^\markup \fontsize #-3 \bold \center-column { "(II)" "3" }_4 b^2_2
    \bar "|"
    a^1 gis^4_4 fis^2 e^1 d^4_4 cis^3 b^1 a^4_4 gis^3 fis^1 a^4 gis^3
    \bar "||"
  }
}
