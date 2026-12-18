\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of five, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major e4^1_1 f g a b \bar "|" c' d'^1 e' f' g' \bar "|" a'_1 b' c''^1
    d'' e'' \bar "|" \clef treble f'' g'' a''_1 b''^1 c''' \bar "|" d'''^1_1 e''' f'''^1 g'''_1
    a''' \bar "|"
    \break

    \clef treble \key c \major b''' a''' g''' f'''_2 e'''^3 \bar "|" d'''_3 c''' b''^3 a''_2
    g'' \bar "|" \clef alto f''^4_4 e'' d'' c'' b' \bar "|" a' g' f' e' d' \bar "|" c' b a g f
    \bar "||"
    \break
  }
}
