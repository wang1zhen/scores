\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % one-finger line 1
    \clef bass \key c \major d,4^\fth_\fth e,^\fth_\fth f,^\fth_\fth g,^\fl 0_1 a,_1 b,_1 c_2 d_2
    e_2 f_3 g_3 a^\fe_3 \bar "|" b^\fth_3 a^\fth_3 g^\fl 0_3 f_2 e_2 d_2 c_1 b,_1 a,_1 g,_\fth
    f,_\fth e,^\fe_\fth \bar "||"
    \break

    % one-finger line 2
    \clef bass \key c \major e,4^1_1 f,^1_1 g,^1_1 a,^\fl 1_2 b,_2 c_2 d_3 e_3 f_3 g_4 a_4 b^\fe_4
    \bar "|" c'^1_4 b^1_4 a^\fl 1_4 g_3 f_3 e_3 d_2 c_2 b,_2 a,_1 g,_1 f,^\fe_1 \bar "||"
    \break

    % one-finger line 3
    \clef bass \key c \major f,4^2_1 g,^2_1 a,^2_1 b,^\fl 2_1 c_2 d_2 e_2 f_2 g_3 a_3 b_3 c'^\fe_3
    \bar "|" d'^2_3 c'^2_3 b^\fl 2_3 a_3 g_2 f_2 e_2 d_2 c_1 b,_1 a,_1 g,^\fe_1 \bar "||"
    \break

    % one-finger line 4
    \clef bass \key c \major g,4^3_4 a,^3_4 b,^3_4 c^\fl 3_3 d_3 e_3 f_2 g_2 a_2 b_1 c'_1 d'^\fe_1
    \bar "|" e'^3_1 d'^3_1 c'^\fl 3_1 b_2 a_2 g_2 f_3 e_3 d_3 c_4 b,_4 a,^\fe_4 \bar "||"
    \break

    % one-finger line 5
    \clef bass \key c \major a,4^4_4 b,^4_4 c^4_4 d^\fl 4_4 e_3 f_3 g_3 a_3 b_2 c'_2 d'_2 e'^\fe_2
    \bar "|" f'^4_2 e'^4_2 d'^\fl 4_2 c'_2 b_3 a_3 g_3 f_3 e_4 d_4 c_4 b,^\fe_4 \bar "||"
    \break
  }
}
