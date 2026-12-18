\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major c'4^2_2 b c' d' e' f' g' a'_1 b' \bar "|" c'' d'' e'' f''^1
    g''_1 a'' b'' c''' d''' \bar "|" e'''^1 f'''_1 g''' \ottava #1 a'''^1 b'''_1 c'''' d''''^1
    e''''_1 f'''' \bar "|"
    \break

    \clef treble \key c \major g'''' f'''' e'''' d''''^3_3 c'''' b''' a'''^3_3 g''' f'''
    \ottava #0 \bar "|" e'''^3_4 d''' c''' b''^3 a'' g'' f'' e'' d'' \bar "|" c'' b' a' g'_2 f'
    e' d' c' b \bar "||"
    \break
  }
}
