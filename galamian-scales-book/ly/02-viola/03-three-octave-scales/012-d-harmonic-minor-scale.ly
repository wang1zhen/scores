\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d {
    \stemlessScales
    \clef alto
    \key d \minor

    d4^1 f e d e f g a bes^1 cis_4 d_0 e
    \bar "|"
    f g a^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_1 bes cis \clef treble d e^\markup \fontsize #-3 \bold "(1)" f g^1 a_1 bes cis
    \bar "|"
    \break
    d^4 cis^4 bes a g_4 f^4 e d \clef alto cis_2 bes a g
    \bar "|"
    f e d_0 cis_4 bes_2 a^1 g f e d f e
    \bar "||"
  }
}
