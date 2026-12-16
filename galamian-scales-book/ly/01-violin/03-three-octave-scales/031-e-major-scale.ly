\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key e \major

    e,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } gis fis e fis gis a b cis dis e^1 fis
    \bar "|"
    gis_1 a b cis dis \ottava #1 e^1 fis_1 gis a^1_1 b cis dis
    \bar "|"
    \break
    e^4_4 dis^4_4 cis b a gis^3_3 fis e \ottava #0 dis^3_3 cis b a
    \bar "|"
    gis fis e dis^3 cis b a gis fis e gis fis
    \bar "||"
  }
}
