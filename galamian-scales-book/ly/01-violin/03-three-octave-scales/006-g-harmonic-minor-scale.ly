\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key g \minor

    g,4 bes a g a bes c d ees fis g a
    \bar "|"
    bes c d^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } ees_1 fis g a^\markup \fontsize #-3 \bold "(1)" bes c^1 d_1 ees fis
    \bar "|"
    \break
    g^4 fis^4 ees d c_3 bes^\markup \fontsize #-3 \bold \center-column { "E" "4" } a g fis ees d c
    \bar "|"
    bes a g fis_2 ees d c bes a g bes a
    \bar "||"
  }
}
