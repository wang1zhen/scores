\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c {
    \stemlessScales
    \clef alto
    \key c \major

    c4 e d c d e f g a b c d
    \bar "|"
    e f g^\markup \fontsize #-3 \bold \underline "1" a b c \clef treble d_1 e f^\markup \fontsize #-3 \bold \underline "1" g_1 a b
    \bar "|"
    \break
    c^\markup \fontsize #-3 \bold \underline "4" b^\markup \fontsize #-3 \bold \underline "4"_\markup \fontsize #-3 \bold \underline "3" a g f^1_3 e^\markup \fontsize #-3 \bold \underline "2"_\markup \fontsize #-3 \bold "(4)" d \clef alto c b a g f^\markup \fontsize #-3 \bold \underline "2"_4
    \bar "|"
    e d c b^2_2 a g f e d c e d
    \bar "||"
  }
}
