\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 3.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major d'4^2_2 c' d' e' f' g' a' b'_1 c'' \bar "|" d'' e'' f''^1 g''
    a''_1 b'' c''' d''' e''' \bar "|" f'''^1 g'''_1 a''' \ottava #1 b'''^1 c''''_1 d''''
    e''''^1 f''''_1 g'''' \bar "|"
    \break

    \clef treble \key c \major a'''' g'''' f'''' e''''^3_3 d'''' c'''' b'''^3_3 a''' g'''
    \ottava #0 \bar "|" f'''^3_4 e''' d''' c'''^3 b'' a'' g'' f'' e'' \bar "|" d'' c'' b' a'_2
    g' f' e' d' c' \bar "||"
    \break
  }
}
