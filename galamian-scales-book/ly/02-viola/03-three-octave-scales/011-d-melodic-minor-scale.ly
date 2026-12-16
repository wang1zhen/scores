\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d {
    \stemlessScales
    \clef alto
    \key d \minor

    d4^\markup \fontsize #-3 \bold \underline "1" f e d e f g a b cis d e
    \bar "|"
    f g_\markup \fontsize #-3 \bold \underline "1" a^\markup \fontsize #-3 \bold \center-column { "(0)" "1" } b cis \clef treble d e^\markup \fontsize #-3 \bold "(1)" f_\markup \fontsize #-3 \bold \underline "1" g a^1_\markup \fontsize #-3 \bold \underline "1" b cis
    \bar "|"
    \break
    d c bes a^3 g_4 f e^\markup \fontsize #-3 \bold \center-column { "A" "4" } d \clef alto c bes a g
    \bar "|"
    f_\markup \fontsize #-3 \bold \underline "2" e d c bes a g f e d f e
    \bar "||"
  }
}
