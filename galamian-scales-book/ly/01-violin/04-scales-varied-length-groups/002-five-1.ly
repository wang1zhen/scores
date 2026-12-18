\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of five, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major a4 b c' d' e' \bar "|" f' g'^1 a' b' c'' \bar "|" d''_1 e''
    f''^1 g'' a'' \bar "|" b'' c''' d'''_1 e'''^1 f''' \bar "|" \ottava #1 g'''^1_1 a''' b'''^1
    c''''_1 d'''' \bar "|"
    \break

    \clef treble \key c \major e''''^\markup \fontsize #-2 "*" d'''' c'''' b'''_2 a'''^3
    \ottava #0 \bar "|" g'''_3 f''' e'''^3 d'''_2 c''' \bar "|" b''^4_4 a'' g'' f'' e''
    \bar "|" d'' c'' b' a' g' \bar "|" f' e' d' c' b \bar "||"
    \break
  }
}
