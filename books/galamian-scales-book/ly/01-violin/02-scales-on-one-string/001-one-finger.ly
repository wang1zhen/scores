\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % one-finger line 1
    \clef treble \key c \major \positionMark "G" a4^1_1 b^1_1 c'^1_1 d'^\fl 1_2 e'_2 f'_2 g'_3 a'_3
    b'_3 c''_4 d''_4 e''^\fe_4 \bar "|" f''^1_4 e''^\fl 1_4 d''_4 c''_3 b'_3 a'_3 g'_2 f'_2 e'_2
    d'_1 c'_1 b^\fe_1 \bar "|"
    \break

    % one-finger line 2
    \clef treble \key c \major b4^2_\fl 1 c'^2 d'^\fl 2_\fe e'_\fl 2 f' g'_\fe a'_\fl 3 b' c''_\fe
    d''_\fl 4 e'' f''^\fe \bar "|" g''^2_\fr f''^\fl 2 e''_\fe d''_\fl 3 c'' b'_\fe a'_\fl 2 g'
    f'_\fe e'_\fl 1 d' c'^\fe_\fe \bar "|"
    \break

    % one-finger line 3
    \clef treble \key c \major c'4^3_\fl 1 d'^\fl 3 e'_\fe f'_\fl 2 g' a'_\fe b'_\fl 3 c'' d''_\fe
    e''_\fl 4 f'' g''^\fe \bar "|" a''^3_\fr g''^\fl 3 f''_\fe e''_\fl 3 d'' c''_\fe b'_\fl 2 a'
    g'_\fe f'_\fl 1 e' d'^\fe_\fe \bar "|"
    \break

    % one-finger line 4
    \clef treble \key c \major d'4^4_\fl 1 e'^\fl 4 f'_\fe g'_\fl 2 a' b'_\fe c''_\fl 3 d'' e''_\fe
    f''_\fl 4 g'' a''^\fe \bar "|" g''^4_\fr f''^\fl 4 e''_\fe d''_\fl 3 c'' b'_\fe a'_\fl 2 g'
    f'_\fe e'_\fl 1 d' c'^\fe_\fe \bar "||"
    \break
  }
}
