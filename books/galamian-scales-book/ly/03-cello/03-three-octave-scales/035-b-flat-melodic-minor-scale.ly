\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative bes, {
    \stemlessScales
    \clef bass
    \key bes \minor

    bes4^1 des^4 c^3 bes c des ees^1 f g a^1_0 bes_1 c_\markup \fontsize #-3 \bold \center-column { "2" "(3)" }
    \bar "|"
    \clef treble des^1_1 ees_2 f_4 g^1 a bes c^1 des ees^1 f g^1 a
    \bar "|"
    \break
    bes^3 aes ges f^2 ees des^2 c bes^3 aes ges f^4 ees
    \bar "|"
    \clef bass des c^4 bes aes ges^4 f ees des^4 c bes des c
    \bar "||"
  }
}
