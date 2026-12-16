\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b, {
    \stemlessScales
    \clef bass
    \key b \minor

    b4^1 d^4 cis^3 b cis d^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } e^1 fis gis ais^1 b cis
    \bar "|"
    \clef treble d^1 e fis gis^1 ais b cis^1 d e^1 fis gis^1 ais
    \bar "|"
    \break
    b^3 a g fis^2 e d^2 cis b^3 a g fis^4 e
    \bar "|"
    \clef bass d^1 cis^3 b a^0 g^4 fis e d^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } cis^3 b^1 d cis
    \bar "||"
  }
}
