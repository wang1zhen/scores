\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees {
    \stemlessScales
    \clef alto
    \key ees \major

    ees4^1_2 g f ees f g aes bes c d ees f
    \bar "|"
    g_1 aes^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } bes c \clef treble d ees^\markup \fontsize #-3 \bold "(1)" f_1 g aes^1_1 bes c d
    \bar "|"
    \break
    ees^4_4 d^4_4 c bes aes g^3_3 f ees d^2_3 \clef alto c bes aes
    \bar "|"
    g^2_3 f ees d c bes aes g f ees g f
    \bar "||"
  }
}
