\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e {
    \stemlessScales
    \clef alto
    \key e \major

    e4^1_2 gis fis e fis gis a b cis dis e fis
    \bar "|"
    gis_1 a^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } b cis \clef treble dis e^\markup \fontsize #-3 \bold "(1)" fis_1 gis a^1_1 b cis dis
    \bar "|"
    \break
    e^4_4 dis^4_4 cis b a gis^3_3 fis e dis^2_3 \clef alto cis b a
    \bar "|"
    gis_3 fis e dis cis b a gis fis e gis fis
    \bar "||"
  }
}
