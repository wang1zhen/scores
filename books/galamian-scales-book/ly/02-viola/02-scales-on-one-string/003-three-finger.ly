\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % three-finger line 1
    \clef alto \key c \major \positionMark "C" d4^1 e f^3_3 g^1_2 a b_4 c'^1_2 d' e' f'^1_2 g' a'
    \bar "|" g' a' g' f' e'^3_4 d' c' b^3_4 a g f^3_4 e \bar "|"
    \break

    % three-finger line 2
    \clef alto \key c \major e4^1_2 f g a^1_2 b c' d'^1_2 e' f' g'^1_2 a' b' \bar "|" a' b' a' g'
    f'^3_4 e' d' c'^3_4 b a g^3_4 f \bar "|"
    \break

    % three-finger line 3
    \clef alto \key c \major f4^1_2 g a b^1_2 c' d' e'^1_2 f' g' a'^1_2 b' c'' \bar "|" b' a'
    g'^3_4 f' e' d'^3_4 c' b a^3_4 g f e^2_1 \bar "|"
    \break

    % three-finger line 4
    \clef alto \key c \major e4^1_2 f g a^1_2 b c' d'^1_2 e' f' g'^1_2 a' b' \bar "|" a'^3 g' f'_4
    e'^3 d' c'_4 b^3 a g_4 f^3 e d \bar "||"
    \break
  }
}
