\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major b4 a b c' d' e' f' g'_1 a' \bar "|" b' c'' d'' e''^1 f''_1 g''
    a'' b'' c''' \bar "|" d'''^1 e'''_1 f''' \ottava #1 g'''^1 a'''_1 b''' c''''^1 d''''_1
    e'''' \bar "|"
    \break

    \clef treble \key c \major f'''' e'''' d'''' c''''^3_3 b''' a''' g'''^3_3 f''' e'''
    \ottava #0 \bar "|" d'''^3_4 c''' b'' a''^3 g'' f'' e'' d'' c'' \bar "|" b' a' g' f'_2 e'
    d' c' b a \bar "||"
    \break
  }
}
