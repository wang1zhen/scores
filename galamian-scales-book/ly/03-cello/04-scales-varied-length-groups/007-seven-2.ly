\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major e,4 f,^1 g, a, b,^1 c d \bar "|" e^1 f g a^1 b c' d'^1 \bar "|"
    \clef treble e' f' g'^1 a' b' c''^1 d'' \bar "|"
    \break

    \clef treble \key c \major e'' f''^1 g'' a''^3 g'' f'' e''^3 \bar "|" d'' c'' b'^3 a' g'
    f'^4 e' \bar "|" \clef bass d' c'^4 b a g^4 f e \bar "|" d^4 c b, a,^4 g, f, e,^3 \bar "||"
    \break
  }
}
