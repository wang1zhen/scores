\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 3.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major g4^2_2 f g a b c' d' e'_1 f' \bar "|" g' a' b'^1 c'' d''_1 e'' f''
    \clef treble g'' a'' \bar "|" b''^1 c'''_1 d''' e'''^1 f'''_1 g''' a'''^1 b'''_1 c''''
    \bar "|"
    \break

    \clef treble \key c \major d'''' c'''' b''' a'''^3_3 g''' f''' e'''^3_3 d''' c''' \bar "|"
    b''^3_4 a'' g'' f''^3 e'' \clef alto d'' c'' b' a' \bar "|" g' f' e' d'_2 c' b a g f
    \bar "||"
    \break
  }
}
