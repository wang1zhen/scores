\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a {
    \stemlessScales
    \clef alto
    \key a \major

    a4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } cis b a b cis d e fis gis a^1 b
    \bar "|"
    \clef treble cis_\markup \fontsize #-3 \bold \center-column { "1" "D" } d e fis gis a^1 b_1 cis d^1_1 e fis gis
    \bar "|"
    \break
    a^4_4 gis^4_4 fis e d cis^3_3 b a gis^3_3 fis_\markup \fontsize #-3 \bold \circle "R" e d
    \bar "|"
    \clef alto cis b a gis^3 fis e d cis b a cis b
    \bar "||"
  }
}
