\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of five, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major b4^1_1 c' d' e' f' \bar "|" g' a'^1 b' c'' d'' \bar "|" e''_1
    f'' g''^1 a'' b'' \bar "|" c''' d''' e'''_1 f'''^1 g''' \bar "|" \ottava #1 a'''^1_1 b'''
    c''''^1 d''''_1 e'''' \bar "|"
    \break

    \clef treble \key c \major f'''' e'''' d'''' c''''_2 b'''^3 \bar "|" a'''_3 g''' \ottava #0
    f'''^3 e'''_2 d''' \bar "|" c'''^4_4 b'' a'' g'' f'' \bar "|" e'' d'' c'' b' a' \bar "|" g'
    f' e' d' c' \bar "||"
    \break
  }
}
