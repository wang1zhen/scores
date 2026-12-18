\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes, {
    \stemlessScales
    \clef bass
    \key bes \minor

    bes4^1 des^4 c^3 bes c des ees^1 f ges a^1_0 bes_1 c^4_3
    \bar "|"
    \clef treble des^1_4 ees_1 f^4 ges^1_4 a^2_1 bes^3_2 c^1_1 des ees^1 f_1 ges^1 a^2_1
    \bar "|"
    \break
    bes^3_2 a ges_2 f^2 ees_3 des^2 c bes^3_2 a^2 ges_4 f^4 ees
    \bar "|"
    \clef bass des_4 c^4 bes a^1_0 ges^4_4 f ees des^4 c bes des c
    \bar "||"
  }
}
