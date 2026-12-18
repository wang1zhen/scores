\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef treble \key c \major
    g4 a b d'^0_0 g'^1_1 a' b' d'' \bar "|"
    g''^1_4 a'' b'' d'''_1 \ottava #1 g'''^1_3 a'''_1 b'''^1 d''''^2_3 \bar "|"
    g''''^3_4 d'''' b''' a'''^2_1 \ottava #0 g'''_3 d'''^4_1 b''_2 a'' \bar "|"
    g'' d'' b' a' g' d'^0_0 b a \bar "||"
    \break

    \clef treble \key c \major
    g4 b d'^0_0 f' g'^1 b' d''_1 f'' \bar "|"
    g''^1 b'' d'''_1 f'''_2 \ottava #1 g'''^1_1 b'''^2 d''''^3_1 f''''^4_2 \bar "|"
    g''''^4_3 f''''^4 d''''^3_1 b'''^2_3 \ottava #0 g'''^1 f'''^\markup \fontsize #-3 \bold \center-column { "E" "4" }_3 d'''^3 b''_4 \bar "|"
    g''^2 f'' d'' b' g' f' d' b \bar "||"
  }
}
