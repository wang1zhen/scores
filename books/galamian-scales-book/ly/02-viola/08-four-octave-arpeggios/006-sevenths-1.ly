\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef alto \key c \major
    c4 d e g^0_0 c'^1_1 d' e' g' \bar "|"
    \clef treble c''^1_4 d'' e'' g''_1 c'''^1_3 d'''_1 e'''^1 g'''^2_3 \bar "|"
    c''''^3_4 g''' e''' d'''^2_1 c'''_3 g''^4_1 e''_2 d'' \bar "|"
    \clef alto c'' g' e' d' c' g^0_0 e d \bar "||"
    \break

    \clef alto \key f \major
    c4 e g^0_0 bes c'^1 e' g'_1 bes' \bar "|"
    \clef treble c''^1 e'' g''_1 bes''_2 c'''^1_1 e'''^2 g'''^3_1 bes'''^4_2 \bar "|"
    c''''^4_3 bes'''^4 g'''^3_1 e'''^2_3 c'''^1 bes''^\markup \fontsize #-3 \bold \center-column { "A" "4" } g''^3 e''_4 \bar "|"
    \clef alto c''^2 bes' g' e' c' bes g e \bar "||"
  }
}
