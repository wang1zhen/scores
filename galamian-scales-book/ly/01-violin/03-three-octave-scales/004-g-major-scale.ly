\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key g \major

    g,4 b a g a b c d e fis g^1_3 a
    \bar "|"
    b c d e fis g a_1 b c^1 d_1 e fis
    \bar "|"
    \break
    g^4 fis^4_3 e d c^1_3 b^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } a g fis e d c
    \bar "|"
    b a g fis^2_2 e d c b a g b a
    \bar "||"
  }
}
