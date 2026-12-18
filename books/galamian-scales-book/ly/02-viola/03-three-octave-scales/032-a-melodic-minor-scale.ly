\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a {
    \stemlessScales
    \clef alto
    \key a \minor

    a4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fingerRows "2 C" "2 C" c b a b c d e fis gis a^1 b
    \bar "|"
    \clef treble c_\markup \fingerRows "" "1 D" d e fis gis a^1_1 b_\markup \fingerRows "" "1" c d^1_\markup \fingerRows "1" "1" e fis gis
    \bar "|"
    \break
    a^4_\markup \fingerRows "4" "4" g^3_\markup \fingerRows "3" "3" f e^3_\markup \fingerRows "" "3" d_3 c b^3_\markup \fingerRows "" "3" a_4 g f^3 e d
    \bar "|"
    \clef alto c b_\markup \fingerRows "" "2 R" a g f e d c b^2 a c b
    \bar "||"
  }
}
