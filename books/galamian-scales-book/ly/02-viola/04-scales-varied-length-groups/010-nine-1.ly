\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major e4 d e f g a b c'_1 d' \bar "|" e' f' g' a'^1 b'_1 c'' d'' e'' f''
    \bar "|" \clef treble g''^1 a''_1 b'' c'''^1 d'''_1 e''' f'''^1 g'''_1 a''' \bar "|"
    \break

    \clef treble \key c \major b''' a''' g''' f'''^3_3 e''' d''' c'''^3_3 b'' a'' \bar "|"
    g''^3_4 f'' \clef alto e'' d''^3 c'' b' a' g' f' \bar "|" e' d' c' b_2 a g f e d \bar "||"
    \break
  }
}
