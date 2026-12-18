\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major e,4 d,^1 e, f, g,^1 a, b, c^1 d \bar "|" e f^1 g a b^1 c'
    \clef treble d' e'^1 f' \bar "|" g' a'^1 b' c'' d''^1 e'' f'' g''^1 a'' \bar "|"
    \break

    \clef treble \key c \major b''^3 a'' g'' f''^3 e'' d'' c''^3 b' a' \bar "|" g'^4 f' e' d'^4
    c' b \clef bass a^4 g f \bar "|" e^4 d c b,^4 a, g, f,^4 e, d, \bar "||"
    \break
  }
}
