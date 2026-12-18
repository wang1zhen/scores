\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 3.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major d,4^1 e, f,^1 g, a, b,^1 c \bar "|" d e^1 f g a^1 b c' \bar "|"
    \clef treble d'^1 e' f' g'^1 a' b' c''^1 \bar "|" d'' e'' f''^1 g'' a'' b''^1 c''' \bar "|"
    \break

    \clef treble \key c \major d'''^3 c''' b'' a''^3 g'' f'' e''^3 \bar "|" d'' c'' b'^3 a' g'
    f'^4 e' \bar "|" \clef bass d' c'^4 b a g^4 f e \bar "|" d^4 c b, a,^4 g, f, e,^3 \bar "||"
    \break
  }
}
