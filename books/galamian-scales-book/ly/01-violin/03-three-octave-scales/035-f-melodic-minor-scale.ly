\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key f \minor

    f,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "D" } aes g f g aes bes c d_1 e f^1_1 g
    \bar "|"
    aes bes c \ottava #1 d e_1 f^1 g_1 aes bes^1_1 c d e
    \bar "|"
    \break
    f^4_4 ees^3_3 des c^3 bes_3 aes g^3 f_4 ees des^3 \ottava #0 c bes
    \bar "|"
    aes g f ees_4 des c bes aes g^2 f aes g
    \bar "||"
  }
}
