\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major d4 e f g a b c' \bar "|" d'_1 e' f' g'^1 a' b' c'' \bar "|" d''_1
    e'' \clef treble f''^1 g'' a''^1 b'' c''' \bar "|"
    \break

    \clef treble \key c \major d'''^1_1 e''' f''' g''' f''' e''' d''' \bar "|" c'''^3_4 b'' a''
    g''^4 f''_3 \clef alto e'' d'' \bar "|" c''^2 b' a' g' f'_2 e' d' \bar "|" c' b a g f e d
    \bar "||"
    \break
  }
}
