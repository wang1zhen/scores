\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d {
    \stemlessScales
    \clef alto
    \key d \major

    d4^\markup \fontsize #-3 \bold \underline "1" fis e d e fis g a b cis d e
    \bar "|"
    fis g^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_1 a b cis \clef treble d^\markup \fontsize #-3 \bold "(1)" e fis_1 g^1 a_1 b cis
    \bar "|"
    \break
    d^4 cis^4_3 b a g_4 fis^3 e d \clef alto cis^2_4 b a g
    \bar "|"
    fis^2_\markup \fontsize #-3 \bold \underline "2" e d cis b a g fis e d fis e
    \bar "||"
  }
}
