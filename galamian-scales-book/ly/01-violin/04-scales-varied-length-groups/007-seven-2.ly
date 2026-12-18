\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major b4^1_1 c' d' e' f' g' a' \bar "|"
    b'_\markup \fontsize #-3 \bold \center-column { "1" "D" } c'' d'' e''^1 f'' g'' a''
    \bar "|" b''_1 c''' d'''^1 e''' f'''^1 g''' a''' \bar "|"
    \break

    \clef treble \key c \major \ottava #1 b'''^1_1 c'''' d'''' e'''' d'''' c'''' b''' \bar "|"
    a'''^3_4 g''' \ottava #0 f''' e'''^4 d'''_3 c''' b'' \bar "|" a''^2 g'' f'' e'' d''_2 c''
    b' \bar "|" a' g' f' e' d' c' b \bar "||"
    \break
  }
}
