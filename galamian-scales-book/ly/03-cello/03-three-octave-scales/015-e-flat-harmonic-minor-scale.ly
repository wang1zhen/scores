\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees, {
    \stemlessScales
    \clef bass
    \key ees \minor

    ees4^1 ges^4 f^3 ees f ges aes^1 bes^3 ces d^1_0 ees^2_1 f^4_3
    \bar "|"
    ges^1_4 aes_1 bes_3 ces^1_4 d^3_1 \clef treble ees f^1_1 ges_2 aes^1_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } bes_1 ces^1 d^2_1
    \bar "|"
    \break
    ees^3_2 d ces_2 bes^2 aes_4 ges^2 f ees^4_2 \clef bass d^3_1 ces_4 bes^4_3 aes
    \bar "|"
    ges_4 f^3_3 ees^1 d^0 ces^4 bes aes ges^4 f ees ges f
    \bar "||"
  }
}
