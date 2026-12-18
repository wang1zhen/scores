\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % three-finger line 1
    \clef treble \key c \major \positionMark "G" a4^1 b c'^3_3 d'^1_2 e' f'_4 g'^1_2 a' b' c''^1_2
    d'' e'' \bar "|" d'' e'' d'' c'' b'^3_4 a' g' f'^3_4 e' d' c'^3_4 b \bar "|"
    \break

    % three-finger line 2
    \clef treble \key c \major b4^1_2 c' d' e'^1_2 f' g' a'^1_2 b' c'' d''^1_2 e'' f'' \bar "|" e''
    f'' e'' d'' c''^3_4 b' a' g'^3_4 f' e' d'^3_4 c' \bar "|"
    \break

    % three-finger line 3
    \clef treble \key c \major c'4^1_2 d' e' f'^1_2 g' a' b'^1_2 c'' d'' e''^1_2 f'' g'' \bar "|"
    f'' e'' d''^3_4 c'' b' a'^3_4 g' f' e'^3_4 d' c' b^2_1 \bar "|"
    \break

    % three-finger line 4
    \clef treble \key c \major b4^1_2 c' d' e'^1_2 f' g' a'^1_2 b' c'' d''^1_2 e'' f'' \bar "|"
    e''^3 d'' c''_4 b'^3 a' g'_4 f'^3 e' d'_4 c'^3 b a \bar "||"
    \break
  }
}
