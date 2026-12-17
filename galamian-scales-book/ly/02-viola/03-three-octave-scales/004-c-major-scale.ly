\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c {
    \stemlessScales
    \clef alto
    \key c \major

    c4 e d c d e f g a b c d
    \bar "|"
    e f g^1_\markup \fingerRows "" "1" a b c \clef treble d_1 e f^1_\markup \fingerRows "" "1" g_1 a b
    \bar "|"
    \break
    c^4_\markup \fingerRows "" "4" b^4_\markup \fingerRows "3" "4" a g f^1_3 e^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_\markup \fingerRows "" "2" d \clef alto c b a g f^2_\markup \fingerRows "4" "2"
    \bar "|"
    e d c b^2_2 a g f e d c e d
    \bar "||"
  }
}
