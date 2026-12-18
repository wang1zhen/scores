\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 3.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major d4 e f g a b c' \bar "|" d' e' f' g'^1 a'_1 b' c'' \bar "|" d''
    e'' \clef treble f''^1 g''_1 a'' b''^1_1 c''' \bar "|" d'''_1 e'''^1 f'''_1 g''' a'''^1_1
    b''' c'''' \bar "|"
    \break

    \clef treble \key c \major d'''' c'''' b''' a''' g'''^3_2 f''' e'''_2 \bar "|" d'''^3
    c'''_3 b'' a''^3 g''_3 f'' e''^4 \bar "|" \clef alto d''_3 c'' b' a' g' f' e' \bar "|" d'
    c' b a g f e \bar "||"
    \break
  }
}
