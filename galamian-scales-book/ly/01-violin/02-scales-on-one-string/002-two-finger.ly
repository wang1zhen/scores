\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % two-finger line 1
    \clef treble \key c \major \positionMark "G" a4^1_1 b^2 c'^1_3 d'^2_2 e'^1_3 f'_2 g'^1 a'_2
    b'^1 c''_2 d''^1 e''_2 \bar "|" f''^3 e''_2 d''^1_3 c''^2 b'_3 a'^2 g'_3 f'^2 e'_3 d'^2 c'_3
    b^2 \bar "|"
    \break

    % two-finger line 2
    \clef treble \key c \major b4^1_1 c' d'^1_3 e'_2 f'^1 g'_2 a'^1 b'_2 c''^1 d''_2 e''^1 f''_2
    \bar "|" g''^3 f''_2 e''^1_3 d''^2 c''_3 b'^2 a'_3 g'^2 f'_3 e'^2 d'_3 c'^2 \bar "|"
    \break

    % two-finger line 3
    \clef treble \key c \major c'4^1_1 d' e'^1_3 f'_2 g'^1 a'_2 b'^1 c''_2 d''^1 e''_2 f''^1 g''_2
    \bar "|" a''^3 g'' f''^1_3 e''^2 d''_3 c''^2 b'_3 a'^2 g'_3 f'^2 e'_3 d'^2 \bar "|"
    \break

    % two-finger line 4
    \clef treble \key c \major d'4^1_1 e' f'^1_3 g'_2 a'^1 b'_2 c''^1 d''_2 e''^1 f''_2
    g''^\fg \markup \override #'(baseline-skip . 1.9) \center-column { "(3)" "1" } a''_4 \bar "|"
    g'' f''^2 e''_3 d''^2 c''_3 b'^2 a'_3 g'^2 f'_3 e'^2 d'_3 c'^2 \bar "|"
    \break

    % two-finger line 5
    \clef treble \key c \major a4^1 b c' d'^4 e'^3 f'^4 g'^3 a' b'^3 c'' d''^3 e'' \bar "|" f''^4
    e''^4 d''^3 c''^4 b' a'^4 g' f'^4 e' d'^4 c' b \bar "|"
    \break

    % two-finger line 6
    \clef treble \key c \major b4^1 c' d' e'^4 f'^3 g' a'^3 b' c''^3 d'' e''^3 f'' \bar "|" g''^4
    f''^4 e''^3 d''^4 c'' b'^4 a' g'^4 f' e'^4 d' c' \bar "|"
    \break

    % two-finger line 7
    \clef treble \key c \major c'4^3 d' e'^3 f' g'^3 a' b'^3 c'' d''^3 e'' f''^3 g'' \bar "|" a''^4
    g''^4 f''^3 e''^4 d'' c''^4 b' a'^4 g' f'^4 e' d'^4 \bar "|"
    \break

    % two-finger line 8
    \clef treble \key c \major d'4^3 e' f'^3 g' a'^3 b' c''^3 d'' e''^3 f'' g''^3 a'' \bar "|"
    g''^3 f''^4 e'' d''^4 c'' b'^4 a' g'^4 f' e'^4 d' c' \bar "||"
    \break
  }
}
