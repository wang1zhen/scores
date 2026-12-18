\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 3.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major a4 b c' d' e' f' g' \bar "|" a' b' c'' d''^1 e''_1 f'' g''
    \bar "|" a'' b'' c'''^1 d'''_1 e''' f'''^1_1 g''' \bar "|" \ottava #1 a'''_1 b'''^1 c''''_1
    d'''' e''''^1_1 f'''' g'''' \bar "|"
    \break

    \clef treble \key c \major a'''' g'''' f'''' e'''' d''''^3_2 c'''' b'''_2 \bar "|" a'''^3
    g'''_3 \ottava #0 f''' e'''^3 d'''_3 c''' b''^4 \bar "|" a''_3 g'' f'' e'' d'' c'' b'
    \bar "|" a' g' f' e' d' c' b \bar "||"
    \break
  }
}
