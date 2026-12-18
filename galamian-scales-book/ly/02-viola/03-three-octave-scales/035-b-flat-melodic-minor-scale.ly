\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes {
    \stemlessScales
    \clef alto
    \key bes \minor

    bes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fingerRows "2 G" "2 C" des c bes c des ees f g_1 a bes^\markup \fontsize #-3 \bold \center-column { "D" "1" }_1 c
    \bar "|"
    \clef treble des_\markup \fingerRows "" "1" ees f g a_1 bes^1 c_\markup \fingerRows "1" "1" des ees^1_\markup \fingerRows "1" "1" f g a
    \bar "|"
    \break
    bes^4_\markup \fingerRows "4" "4" aes^3_\markup \fingerRows "3" "3" ges f^3_\markup \fingerRows "" "3" ees_3 des c^3_\markup \fingerRows "" "3" bes_4 aes ges^3 f ees
    \bar "|"
    \clef alto des c_\markup \fingerRows "" "2 D R" bes aes_4 ges f ees des c^2 bes des c
    \bar "||"
  }
}
