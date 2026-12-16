\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative des {
    \stemlessScales
    \clef alto
    \key des \major

    des4 f ees des ees f ges aes bes c des ees
    \bar "|"
    f ges^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_1 aes bes c \clef treble des^\markup \fontsize #-3 \bold "(1)" ees f_1 ges^1 aes_1 bes c
    \bar "|"
    \break
    des^\markup \fontsize #-3 \bold \underline "4" c^\markup \fontsize #-3 \bold \underline "4" bes aes ges_4 f^3 ees des \clef alto c^2_4 bes aes ges
    \bar "|"
    f_\markup \fontsize #-3 \bold \underline "2" ees des c bes aes ges f ees des f ees
    \bar "||"
  }
}
