\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % four-finger line 1
    \clef bass \key c \major a,4^\fth b,^1 c^2 d^3 e^\fth f^1 g^2 a^3 b^\fth c'^1 d'^2 e'^3_3
    \bar "|" f'^4_3 e'^3_3 d'^2 c'^1 b^\fth a^3 g^2 f^1 e^\fth d^3_2 c^2_1 b,^1_\fth \bar "||"
    \break

    % four-finger line 2
    \clef bass \key c \major b,4^\fth c^1 d^2 e^3 f^\fth g^1 a^2 b^3 c'^\fth d'^1 e'^2 f'^3_3
    \bar "|" g'^4_3 f'^3_3 e'^2 d'^1 c'^\fth b^3 a^2 g^1 f^\fth e^3_2 d^2_1 c^1_\fth \bar "||"
    \break

    % four-finger line 3
    \clef bass \key c \major c4^\fth d^1 e^2 f^3 g^\fth a^1 b^2 c'^3 d'^\fth e'^1 f'^2 g'^3_3
    \bar "|" a'^4_3 g'^3_3 f'^2 e'^1 d'^\fth c'^3 b^2 a^1 g^\fth f^3_2 e^2_1 d^1_\fth \bar "||"
    \break

    % four-finger line 4
    \clef bass \key c \major c4^\fth d^1 e^2 f^3 g^\fth a^1 b^2 c'^3 d'^\fth e'^1 f'^2 g'^3
    \bar "|" f'^3 e'^2 d'^1 c'^\fth b^3 a^2 g^1 f^\fth e^3 d^2 c^1 b,^\fth \bar "||"
    \break
  }
}
