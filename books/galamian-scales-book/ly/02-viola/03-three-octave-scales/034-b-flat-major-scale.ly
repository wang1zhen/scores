\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes {
    \stemlessScales
    \clef alto
    \key bes \major

    bes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fingerRows "2 G" "2 C" d c bes c d ees f g_1 a bes^1 c
    \bar "|"
    \clef treble d_\markup \fingerRows "" "1 D" ees f_1 g a_1 bes^1 c_\markup \fingerRows "1" "1" d ees^1_\markup \fingerRows "1" "1" f g a
    \bar "|"
    \break
    bes^4_\markup \fingerRows "" "4" a^4_\markup \fingerRows "4" "4" g f ees d^3_\markup \fingerRows "3" "3" c bes a^3_\markup \fingerRows "4 A" "3" g f ees_\markup \fingerRows "" "4 D R"
    \bar "|"
    \clef alto d_3 c bes a^3 g f ees d c bes d c
    \bar "||"
  }
}
