\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes {
    \stemlessScales
    \clef alto
    \key bes \major

    bes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "C" } d c bes c d ees f g_1 a bes^1 c
    \bar "|"
    \clef treble d_\markup \fontsize #-3 \bold \center-column { \underline "(1)" "(D)" } ees f_1 g a_1 bes^1 c_\markup \fontsize #-3 \bold \underline "1" d ees^1_\markup \fontsize #-3 \bold \underline "1" f g a
    \bar "|"
    \break
    bes^\markup \fontsize #-3 \bold \underline "4" a^4_\markup \fontsize #-3 \bold \underline "4" g f ees d^3_\markup \fontsize #-3 \bold \underline "3" c bes a^3_\markup \fontsize #-3 \bold \center-column { "4" "A" \underline "(3)" } g f ees_\markup \fontsize #-3 \bold \center-column { \underline "(4)" "(D)" \circle "R" }
    \bar "|"
    \clef alto d_3 c bes a^3 g f ees d c bes d c
    \bar "||"
  }
}
