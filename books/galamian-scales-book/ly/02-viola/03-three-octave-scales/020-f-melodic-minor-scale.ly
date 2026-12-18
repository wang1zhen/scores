\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f {
    \stemlessScales
    \clef alto
    \key f \minor

    f4^1_\markup \fingerRows "2" "2" aes g f g aes bes c d e f g
    \bar "|"
    aes_\markup \fingerRows "" "1" bes c^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \clef treble d e f_1 g^\markup \fontsize #-3 \bold "(1)"_\markup \fingerRows "" "1" aes bes_\markup \fingerRows "1" "1" c^1 d e
    \bar "|"
    \break
    f^4_4 ees^3_\markup \fingerRows "3" "3" des c^3_\markup \fingerRows "" "3" bes_3 aes g^4_\markup \fingerRows "" "3" f_\markup \fontsize #-3 \bold \center-column { "4" "A" } ees des \clef alto c bes
    \bar "|"
    aes g_\markup \fingerRows "" "2" f ees des c bes aes g f aes g
    \bar "||"
  }
}
