\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e, {
    \stemlessScales
    \clef bass
    \key e \minor

    e4^1 g^4 fis^3 e fis g^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } a^1 b cis dis^1 e fis
    \bar "|"
    g^1 a b cis^1 \clef treble dis e fis^1 g a^1 b cis^1 dis
    \bar "|"
    \break
    e^3 d c b^2 a g^2 fis e^4 d \clef bass c b^4 a^2
    \bar "|"
    g^1 fis^3 e^1 d^0 c^4 b a g^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } fis^3 e^1 g^4 fis^3
    \bar "||"
  }
}
