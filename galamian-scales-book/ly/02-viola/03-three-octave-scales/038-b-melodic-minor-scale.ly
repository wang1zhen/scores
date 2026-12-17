\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b {
    \stemlessScales
    \clef alto
    \key b \minor

    b4^1_\markup \fingerRows "2 G" "2 C" d cis b cis d e fis gis_1 ais b^1_\markup \fingerRows "1" "1" cis
    \bar "|"
    \clef treble d_\markup \fingerRows "" "1 D" e fis gis ais_\markup \fingerRows "1" "1" b^1 cis_\markup \fingerRows "1" "1" d e^1_\markup \fingerRows "1" "1" fis gis ais
    \bar "|"
    \break
    b^4_\markup \fingerRows "4" "4" a^3_\markup \fingerRows "3" "3" g fis^3_\markup \fingerRows "" "3" e_3 d cis^3_\markup \fingerRows "" "3" b_4 a g^3_\markup \fingerRows "" "4 D" fis e
    \bar "|"
    \clef alto d cis_\markup \fingerRows "" "2 D" b a_\markup \fingerRows "4 D" "4 G" g fis e d cis^2 b d cis
    \bar "||"
  }
}
