\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key c \minor

    c,4^1_2 ees d c d ees f g aes^1 b c d
    \bar "|"
    ees_1 f g aes b \ottava #1 c d^1_1 ees f^1_1 g aes b
    \bar "|"
    \break
    c^4_4 b^4_4 aes g f ees^4_4 d c \ottava #0 b aes g f
    \bar "|"
    ees d_2 c b aes g^1 f ees d c ees d
    \bar "||"
  }
}
