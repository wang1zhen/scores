\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative g, {
    \stemlessScales
    \clef bass
    \key g \minor

    g4^0 bes^2 a^1 g a bes c_1 d^0 ees^1 fis_1 g a^0_1
    \bar "|"
    bes^1 c \clef treble d^4_1 ees^1 fis^3_1 g^4 a^1_1 bes c^1 d_1 ees^1 fis^2_1
    \bar "|"
    \break
    g^3_2 fis ees_2 d^2 c_3 bes^2 a g^4_2 fis ees_2 d^4 \clef bass c_4
    \bar "|"
    bes a^0 g^4_2 fis ees_4 d^0 c^4 bes_2 a g bes a
    \bar "||"
  }
}
