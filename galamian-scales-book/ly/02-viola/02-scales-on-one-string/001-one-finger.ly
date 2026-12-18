\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % one-finger line 1
    \clef alto \key c \major \positionMark "C" d4^1_1 e^1_1 f^1_1 g^\fl 1_2 a_2 b_2 c'_3 d'_3 e'_3
    f'_4 g'_4 a'^\fe_4 \bar "|" b'^1_4 a'^\fl 1_4 g'_4 f'_3 e'_3 d'_3 c'_2 b_2 a_2 g_1 f_1 e^\fe_1
    \bar "|"
    \break

    % one-finger line 2
    \clef alto \key c \major e4^2_\fl 1 f^2 g^\fl 2_\fe a_\fl 2 b c'_\fe d'_\fl 3 e' f'_\fe
    g'_\fl 4 a' b'^\fe \bar "|" c''^2_\fr b'^\fl 2 a'_\fe g'_\fl 3 f' e'_\fe d'_\fl 2 c' b_\fe
    a_\fl 1 g f^\fe_\fe \bar "|"
    \break

    % one-finger line 3
    \clef alto \key c \major f4^3_\fl 1 g^\fl 3 a_\fe b_\fl 2 c' d'_\fe e'_\fl 3 f' g'_\fe a'_\fl 4
    b' c''^\fe \bar "|" d''^3_\fr c''^\fl 3 b'_\fe a'_\fl 3 g' f'_\fe e'_\fl 2 d' c'_\fe b_\fl 1 a
    g^\fe_\fe \bar "|"
    \break

    % one-finger line 4
    \clef alto \key c \major g4^4_\fl 1 a^\fl 4 b_\fe c'_\fl 2 d' e'_\fe f'_\fl 3 g' a'_\fe
    b'_\fl 4 c'' d''^\fe \bar "|" c''^4_\fr b'^\fl 4 a'_\fe g'_\fl 3 f' e'_\fe d'_\fl 2 c' b_\fe
    a_\fl 1 g f^\fe_\fe \bar "||"
    \break
  }
}
