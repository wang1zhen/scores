\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c {
    \stemlessScales
    \clef alto
    \key c \minor

    c4 ees d c d ees f g aes b c d
    \bar "|"
    ees f g^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } aes_1 b c \clef treble d^\markup \fontsize #-3 \bold "(1)" ees f^1 g_1 aes b
    \bar "|"
    \break
    c^4 b^4 aes g f_3 ees^\markup \fontsize #-3 \bold \center-column { "A" "4" } d \clef alto c b aes g f
    \bar "|"
    ees d c b_2 aes g f ees d c ees d
    \bar "||"
  }
}
