\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees {
    \stemlessScales
    \clef alto
    \key ees \minor

    ees4^1_2 ges f ees f ges aes bes ces^1_1 d ees f
    \bar "|"
    ges aes bes^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } ces_1 d \clef treble ees f^\markup \fontsize #-3 \bold "(1)" ges aes^1 bes_1 ces d
    \bar "|"
    \break
    ees^4_4 d^4 ces bes aes_4 ges^4 f ees \clef alto d ces bes aes
    \bar "|"
    ges_3 f ees d ces bes^1 aes ges f ees ges f
    \bar "||"
  }
}
