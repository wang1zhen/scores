\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e {
    \stemlessScales
    \clef alto
    \key e \minor

    e4^1_\markup \fingerRows "2" "2" g fis e fis g a b cis dis e fis
    \bar "|"
    g_\markup \fingerRows "1" "1" a b^\markup \fontsize #-3 \bold \center-column { "(4)" "1" }_1 cis \clef treble dis e^\markup \fontsize #-3 \bold "(1)" fis_\markup \fingerRows "" "1" g a_\markup \fingerRows "" "1" b^1_1 cis dis
    \bar "|"
    \break
    e d^3_\markup \fingerRows "" "3" c b^3_\markup \fingerRows "" "3" a_3 g fis^4_\markup \fingerRows "" "3" e_\markup \fontsize #-3 \bold \center-column { "4" "A" } d \clef alto c b a
    \bar "|"
    g fis_\markup \fingerRows "2" "2" e d c b a g fis e g fis
    \bar "||"
  }
}
