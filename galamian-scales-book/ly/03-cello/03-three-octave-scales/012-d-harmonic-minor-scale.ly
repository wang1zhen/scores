\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d, {
    \stemlessScales
    \clef bass
    \key d \minor

    d4^1 f^4 e^3 d e f g^0 a^1 bes cis^1 d e
    \bar "|"
    f^1 g a bes^1_\markup \fontsize #-3 \bold "I" cis^3 \clef treble d^4 e^1_1 f^2 g^1 a^2_1 bes^1 cis^2_1
    \bar "|"
    \break
    d^3_2 cis bes_2 a^2 g_4 f^2 e d^4_4 \clef bass cis bes a^4 g
    \bar "|"
    f e^4 d cis bes^2 a^1 g^0 f^4 e d f e
    \bar "||"
  }
}
