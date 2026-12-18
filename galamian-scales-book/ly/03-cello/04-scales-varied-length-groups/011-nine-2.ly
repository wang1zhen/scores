\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of nine, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major f,4^2 e,^1 f, g, a,^1 b, c d^1 e \bar "|" f g^1 a b c'^1 d'
    \clef treble e' f'^1 g' \bar "|" a' b'^1 c'' d'' e''^1 f'' g'' a''^1 b'' \bar "|"
    \break

    \clef treble \key c \major c'''^3 b'' a'' g''^3 f'' e'' d''^3 c'' b' \bar "|" a'^3 g' f'
    e'^4 d' c' \clef bass b^4 a g \bar "|" f^4 e d c^4 b, a, g,^4 f, e, \bar "||"
    \break
  }
}
