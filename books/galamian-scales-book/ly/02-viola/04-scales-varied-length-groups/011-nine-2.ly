\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major f4^2_2 e f g a b c' d'_1 e' \bar "|" f' g' a' b'^1 c''_1 d'' e''
    \clef treble f'' g'' \bar "|" a''^1 b''_1 c''' d'''^1 e'''_1 f''' g'''^1 a'''_1 b'''
    \bar "|"
    \break

    \clef treble \key c \major c'''' b''' a''' g'''^3_3 f''' e''' d'''^3_3 c''' b'' \bar "|"
    a''^3_4 g'' f'' e''^3 \clef alto d'' c'' b' a' g' \bar "|" f' e' d' c'_2 b a g f e
    \bar "||"
    \break
  }
}
