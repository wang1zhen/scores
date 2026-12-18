\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major d,4 e,^1 f, g, a,^1 b, c \bar "|" d^1 e f g^1 a b c'^1 \bar "|"
    \clef treble d' e' f'^1 g' a' b'^1 c'' \bar "|"
    \break

    \clef treble \key c \major d'' e''^1 f'' g''^3 f'' e''^1 d''^3 \bar "|" c'' b'^1 a'^3 g' f'
    e'^4 d' \bar "|" \clef bass c' b^4 a g f^4 e d \bar "|" c^4 b, a, g,^4 f, e, d,^1 \bar "||"
    \break
  }
}
