\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \minor

    b4^1_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } d cis b cis d e fis gis_1 ais b^1_\markup \fontsize #-3 \bold \underline "1" cis
    \bar "|"
    \clef treble d_\markup \fontsize #-3 \bold \center-column { \underline "(1)" "(D)" } e fis gis ais_\markup \fontsize #-3 \bold \underline "1" b^1 cis_\markup \fontsize #-3 \bold \underline "1" d e^1_\markup \fontsize #-3 \bold \underline "1" fis gis ais
    \bar "|"
    \break
    b^4_\markup \fontsize #-3 \bold \underline "4" a^3_\markup \fontsize #-3 \bold \underline "3" g fis^\markup \fontsize #-3 \bold \underline "3"_\markup \fontsize #-3 \bold \underline "(3)" e_3 d cis^\markup \fontsize #-3 \bold \underline "3"_\markup \fontsize #-3 \bold \underline "(3)" b_4 a g^3_\markup \fontsize #-3 \bold \center-column { \underline "(4)" "(D)" } fis e
    \bar "|"
    \clef alto d cis_\markup \fontsize #-3 \bold \center-column { \underline "(2)" "(D)" } b a_\markup \fontsize #-3 \bold \center-column { "4" "D" \underline "(4)" "(G)" } g fis e d cis^2 b d cis
    \bar "||"
  }
}
