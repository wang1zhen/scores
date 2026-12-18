\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Broken fourths in one position: source/03-cello.pdf p81
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % line 1
    \clef bass \key c \major
      d,4\th g,^3 e,^1 a,\th f,^2 b,^1 g,^3 c^2 a,\th d^3 b,^1 e\th \bar "|" \newMeasure
      c^2 f^1 d^3 g^2 e\th a^3 f^1 b\th g^2 c'^1 a^3 d'^2 \bar "|" \newMeasure
      e'^3 b\th d'^2 a^3 c'^1 g^2 b\th f^1 a^3 e\th g^2 d^3 \bar "|" \newMeasure
      f^1 c^2 e\th b,^1 d^3 a,\th c^2 g,^3 b,^1 f,^2 a,\th e,^1 \bar "||"
    \break

    % line 2
    \clef bass \key c \major
      f,4\th b,^3 g,^1 c\th a,^2 d^1 b,^3 e^2 c\th f^3 d^1 g\th \bar "|" \newMeasure
      e^2 a^1 f^3 b^2 g\th c'^3 a^1 d'\th b^2 e'^1 c'^3 f'^2 \bar "|" \newMeasure
      g'^3 d'\th f'^2 c'^3 e'^1 b^2 d'\th a^1 c'^3 g\th b^2 f^3 \bar "|" \newMeasure
      a^1 e^2 g\th d^1 f^3 c\th e^2 b,^3 d^1 a,^2 c\th g,^1 \bar "||"
    \break

    % line 3
    \clef bass \key c \major
      a,4\th d^3 b,^1 e\th c^2 f^1 d^3 g^2 e\th a^3 f^1 b\th \bar "|" \newMeasure
      g^2 c'^1 a^3 d'^2 b\th e'^3 c'^1 f'\th d'^2 g'^1 e'^3 a'^2 \bar "|" \newMeasure
      b'^3 f'\th a'^2 e'^3 g'^1 d'^2 f'\th c'^1 e'^3 b\th d'^2 a^3 \bar "|" \newMeasure
      c'^1 g^2 b\th f^1 a^3 e\th g^2 d^3 f^1 c^2 e\th b,^1 \bar "||"
    \break

    % line 4
    \clef bass \key c \major
      c4\th f^3 d^1 g\th e^2 a^1 f^3 b^2 g\th c'^3 a^1 d'\th \bar "|" \newMeasure
      \clef treble b^2 e'^1 c'^3 f'^2 d'\th g'^3 e'^1 a'\th f'^2 b'^1 g'^3 c''^2 \bar "|" \newMeasure
      d''^3 a'\th c''^2 g'^3 b'^1 f'^2 a'\th e'^1 g'^3 d'\th f'^2 c'^3 \bar "|" \newMeasure
      \clef bass e'^1 b^2 d'\th a^1 c'^3 g\th b^2 f^3 a^1 e^2 g\th d^1 \bar "||"
  }
}
