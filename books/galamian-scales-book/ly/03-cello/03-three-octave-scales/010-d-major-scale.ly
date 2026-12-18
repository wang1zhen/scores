\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d, {
    \stemlessScales
    \clef bass
    \key d \major

    d4^1 fis^4 e^2 d e fis g^0 a^1 b cis d^0 e^1
    \bar "|"
    fis g a^0 b^1 cis \clef treble d e^1 fis^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } g^1 a^2 b^1 cis
    \bar "|"
    \break
    d^3 cis b a^2 g fis^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } e d^4 \clef bass cis b a^0 g^4
    \bar "|"
    fis e d^0 cis^4 b a g^0 fis^4 e d fis e
    \bar "||"
  }
}
