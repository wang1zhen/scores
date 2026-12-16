\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e {
    \stemlessScales
    \clef alto
    \key e \minor

    e4^1_\markup \fontsize #-3 \bold \underline "2" g fis e fis g a b cis dis e fis
    \bar "|"
    g_\markup \fontsize #-3 \bold \underline "1" a b^\markup \fontsize #-3 \bold \center-column { "(4)" "1" }_1 cis \clef treble dis e^\markup \fontsize #-3 \bold "(1)" fis_\markup \fontsize #-3 \bold \underline "(1" g a_\markup \fontsize #-3 \bold \underline "1)" b^1_1 cis dis
    \bar "|"
    \break
    e d^\markup \fontsize #-3 \bold \underline "3" c b^\markup \fontsize #-3 \bold \underline "3" a_3 g fis^4_\markup \fontsize #-3 \bold \underline "(3)" e_\markup \fontsize #-3 \bold \center-column { "4" "A" } d \clef alto c b a
    \bar "|"
    g fis_\markup \fontsize #-3 \bold \underline "2" e d c b a g fis e g fis
    \bar "||"
  }
}
