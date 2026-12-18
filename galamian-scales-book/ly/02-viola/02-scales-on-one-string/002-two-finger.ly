\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % two-finger line 1
    \clef alto \key c \major \positionMark "C" d4^1_1 e^2 f^1_3 g^2_2 a^1_3 b_2 c'^1 d'_2 e'^1 f'_2
    g'^1 a'_2 \bar "|" b'^3 a'_2 g'^1_3 f'^2 e'_3 d'^2 c'_3 b^2 a_3 g^2 f_3 e^2 \bar "|"
    \break

    % two-finger line 2
    \clef alto \key c \major e4^1_1 f g^1_3 a_2 b^1 c'_2 d'^1 e'_2 f'^1 g'_2 a'^1 b'_2 \bar "|"
    c''^3 b'_2 a'^1_3 g'^2 f'_3 e'^2 d'_3 c'^2 b_3 a^2 g_3 f^2 \bar "|"
    \break

    % two-finger line 3
    \clef alto \key c \major f4^1_1 g a^1_3 b_2 c'^1 d'_2 e'^1 f'_2 g'^1 a'_2 b'^1 c''_2 \bar "|"
    d''^3 c'' b'^1_3 a'^2 g'_3 f'^2 e'_3 d'^2 c'_3 b^2 a_3 g^2 \bar "|"
    \break

    % two-finger line 4
    \clef alto \key c \major g4^1_1 a b^1_3 c'_2 d'^1 e'_2 f'^1 g'_2 a'^1 b'_2
    c''^1 d''_4 \bar "|"
    c'' b'^2 a'_3 g'^2 f'_3 e'^2 d'_3 c'^2 b_3 a^2 g_3 f^2 \bar "|"
    \break

    % two-finger line 5
    \clef alto \key c \major d4^1 e f g^4 a^3 b c'^3 d' e'^3 f' g'^3 a' \bar "|" b'^4 a'^4 g'^3
    f'^4 e' d'^4 c' b^4 a g^4 f e \bar "|"
    \break

    % two-finger line 6
    \clef alto \key c \major e4^1 f g a b^3 c' d'^3 e' f'^3 g' a'^3 b' \bar "|" c''^4 b'^4 a'^3
    g'^4 f' e'^4 d' c'^4 b a^4 g f \bar "|"
    \break

    % two-finger line 7
    \clef alto \key c \major f4^3 g a^3 b c'^3 d' e'^3 f' g'^3 a' b'^3 c'' \bar "|" d''^4 c''^4
    b'^3 a'^4 g' f'^4 e' d'^4 c' b^4 a g^4 \bar "|"
    \break

    % two-finger line 8
    \clef alto \key c \major g4^3 a b^3 c' d'^3 e' f'^3 g' a'^3 b' c''^3 d'' \bar "|" c''^3 b'^4 a'
    g'^4 f' e'^4 d' c'^4 b a^4 g f \bar "||"
    \break
  }
}
