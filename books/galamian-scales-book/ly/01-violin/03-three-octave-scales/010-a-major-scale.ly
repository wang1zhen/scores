\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key a \major

    a,4 cis b a b cis d e fis gis a b
    \bar "|"
    cis d^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_1 e fis gis a^\markup \fontsize #-3 \bold "(1)" b cis_1 \ottava #1 d^1 e_1 fis gis
    \bar "|"
    \break
    a^4 gis^4 fis e d_4 \ottava #0 cis^3 b a gis^2 fis e d
    \bar "|"
    cis_2 b a gis fis e d cis b a cis b
    \bar "||"
  }
}
