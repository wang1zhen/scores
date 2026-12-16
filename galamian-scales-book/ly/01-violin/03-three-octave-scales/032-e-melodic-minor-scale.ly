\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key e \minor

    e,4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } g fis e fis g a b cis dis e^1 fis
    \bar "|"
    g a b cis dis \ottava #1 e^1_1 fis g a^1_1 b cis dis
    \bar "|"
    \break
    e^4_4 d^3_3 c b^3 a_3 g fis^3 e_4 \ottava #0 d c^3 b a
    \bar "|"
    g fis e d c b a g fis^2 e g fis
    \bar "||"
  }
}
