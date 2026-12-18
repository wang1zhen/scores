\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of five, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major e,4 f, g,^1 a, b, \bar "|" c^1 d e f^1 g \bar "|" a b^1 c' d' e'^1
    \bar "|" \clef treble f' g' a'^1 b' c'' \bar "|" d''^1 e'' f'' g''^1 a'' \bar "|"
    \break

    \clef treble \key c \major b''^3 a'' g'' f''^3 e'' \bar "|" d'' c''^3 b' a' g'^4 \bar "|"
    f' e' d'^4 \clef bass c' b \bar "|" a^4 g f e^4 d \bar "|" c b,^4 a, g, f,^4 \bar "||"
    \break
  }
}
