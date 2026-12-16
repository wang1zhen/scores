\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c {
    \stemlessScales
    \clef alto
    \key c \minor

    c4 ees d c d ees f g a b c^1_\markup \fontsize #-3 \bold \underline "3" d
    \bar "|"
    ees f g_\markup \fontsize #-3 \bold \underline "1" a b c \clef treble d ees f_\markup \fontsize #-3 \bold \underline "(1)" g^\markup \fontsize #-3 \bold \underline "1"_1 a b
    \bar "|"
    \break
    c^\markup \fontsize #-3 \bold \underline "4" bes^\markup \fontsize #-3 \bold \underline "3" aes g^\markup \fontsize #-3 \bold \underline "3"_1 f_3 ees d_\markup \fontsize #-3 \bold \underline "(3)" \clef alto c bes aes g^3_3 f
    \bar "|"
    ees d c bes aes g f ees d c ees d
    \bar "||"
  }
}
