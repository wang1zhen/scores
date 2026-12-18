\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of five, exercise 1.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major d,4^1 e, f,^1 g, a, \bar "|" b,^1 c d e^1 f \bar "|" g a^1 b c'
    d'^1 \bar "|" \clef treble e' f' g'^1 a' b' \bar "|" c''^1 d'' e'' f''^1 g'' \bar "|"
    \break

    \clef treble \key c \major a''^3 g'' f'' e''^3 d'' \bar "|" c'' b'^3 a' g' f'^4 \bar "|" e'
    d' c'^4 b a \bar "|" \clef bass g^4 f e d^4 c \bar "|" b, a,^4 g, f, e,^3 \bar "||"
    \break
  }
}
