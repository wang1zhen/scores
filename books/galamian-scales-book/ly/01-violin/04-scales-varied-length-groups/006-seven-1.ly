\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major a4 b c' d' e' f' g' \bar "|" a'_1 b' c'' d''^1 e'' f'' g''
    \bar "|" a''_1 b'' c'''^1 d''' e'''^1 f''' g''' \bar "|"
    \break

    \clef treble \key c \major \ottava #1 a'''^1_1 b''' c'''' d'''' c'''' b''' a''' \bar "|"
    g'''^3_4 f''' \ottava #0 e''' d'''^4 c'''_3 b'' a'' \bar "|" g''^2 f'' e'' d'' c''_2 b' a'
    \bar "|" g' f' e' d' c' b a \bar "||"
    \break
  }
}
