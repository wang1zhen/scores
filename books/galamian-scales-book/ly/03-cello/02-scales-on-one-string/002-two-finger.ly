\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % two-finger line 1
    \clef treble \key c \major b4^\fth_1 c'^1_2 d'^\fth_4 e'^1_2 f'^\fth_3 g'_2 a'^\fth b'_2
    c''^\fth d''_2 e''^\fth f''_2 \bar "|" g''^2_3 f'' e''^\fth_3 d''^1 c''_3 b'^1 a'_3 g'^1 f'_3
    e'^1 d'_3 c'^1_1 \bar "||"
    \break

    % two-finger line 2
    \clef treble \key c \major c'4^\fth_1 d'^1_2 e'^\fth_4 f'^1_2 g'^\fth_3 a'_2 b'^\fth c''_2
    d''^\fth e''_2 f''^\fth g''_2 \bar "|" a''^2_3 g'' f''^\fth_3 e''^1 d''_3 c''^1 b'_3 a'^1 g'_3
    f'^1 e'_3 d'^1_1 \bar "||"
    \break

    % two-finger line 3
    \clef treble \key c \major d'4^1_1 e'^2_2 f'^1_3 g'_2 a'^1 b'_2 c''^1 d''_2 e''^1 f''_2 g''^1
    a''_2 \bar "|" b''^3 a'' g''^1_3 f''^2 e''_3 d''^2 c''_3 b'^2 a'_3 g'^2 f'_3 e'^2_2 \bar "||"
    \break

    % two-finger line 4
    \clef treble \key c \major e'4^1_1 f'^2_2 g'^1_3 a'_2 b'^1 c''_2 d''^1 e''_2 f''^1 g''_2 a''^1
    b''_2 \bar "|" a''^1_3 g'' f''^1_3 e''^2 d''_3 c''^2 b'_3 a'^2 g'_3 f'^2_2 e'_3 d'^2_2
    \bar "||"
    \break

    % two-finger line 5
    \clef treble \key c \major b4^1 c'^1 d'^3 e'^4 f'^3 g'^4 a'^3 b' c''^3 d'' e''^3 f''^4 \bar "|"
    g''^4 f''^4 e''^3 d''^4 c'' b'^4 a' g'^4 f'^3 e'^4 d'^3 c'^1 \bar "||"
    \break

    % two-finger line 6
    \clef treble \key c \major c'4^1 d'^1 e'^3 f'^4 g'^3 a'^4 b'^3 c'' d''^3 e'' f''^3 g''^4
    \bar "|" a''^4 g''^4 f''^3 e''^4 d'' c''^4 b' a'^4 g'^3 f'^4 e'^3 d'^1 \bar "||"
    \break

    % two-finger line 7
    \clef treble \key c \major d'4^2 e'^3 f'^2 g'^3 a'^2 b'^3 c''^2 d'' e''^2 f'' g''^2 a''^3
    \bar "|" b''^4 a''^3 g''^2 f''^3 e''^2 d''^3 c''^2 b'^3 a'^2 g'^3 f'^2 e'^3 \bar "||"
    \break

    % two-finger line 8
    \clef treble \key c \major e'4^2 f'^3 g'^2 a'^3 b'^2 c''^3 d''^2 e'' f''^2 g'' a''^2 b''^3
    \bar "|" c'''^3 b''^2 a''^3 g''^2 f''^3 e''^2 d''^3 c''^2 b'^3 a'^2 g'^3 f'^2 \bar "||"
    \break
  }
}
