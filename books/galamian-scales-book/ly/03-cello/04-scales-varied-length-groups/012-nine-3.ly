\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 3.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major g,4^2 f,^1 g, a, b,^1 c d e^1 f \bar "|" g a^1 b \clef treble c'
    d'^1 e' f' g'^1 a' \bar "|" b' c''^1 d'' e'' f''^1 g'' a'' b''^1 c''' \bar "|"
    \break

    \clef treble \key c \major d'''^3 c''' b'' a''^3 g'' f'' e''^3 d'' c'' \bar "|" b'^3 a' g'
    f'^4 e' d' \clef bass c'^4 b a \bar "|" g^4 f e d^4 c b, a,^4 g, f, \bar "||"
    \break
  }
}
