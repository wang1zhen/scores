\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Sixths on one string: source/03-cello.pdf p97
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % C-String
    \clef bass \key c \major \stringMark "C-String"
      d,4\th b,^3 e,\th c^3 f,\th d^3 g,^\etcMark e \bar "|" \newMeasure
      a, f b, g c a d b \bar "|" \newMeasure
      c'^3 e\th b^3 d\th a^3 c\th g^\etcMark b, \bar "|" \newMeasure
      f a, e g, d f, c e, \bar "||"
    \break

    % G-String
    \clef bass \key c \major \stringMark "G-String"
      a,4\th f^3 b,\th g^3 c\th a^3 d^\etcMark b \bar "|" \newMeasure
      e c' f d' g e' a f' \bar "|" \newMeasure
      g'^3 b\th f'^3 a\th e'^3 g\th d'^\etcMark f \bar "|" \newMeasure
      c' e b d a c g b, \bar "||"
    \break

    % D-String
    \clef bass \key c \major \stringMark "D-String"
      e4\th c'^3 f\th d'^3 g\th e'^3 a^\etcMark f' \bar "|" \newMeasure
      \clef treble b g' c' a' d' b' e' c'' \bar "|" \newMeasure
      d''^3 f'\th c''^3 e'\th b'^3 d'\th a'^\etcMark c' \bar "|" \newMeasure
      \clef bass g' b f' a e' g d' f \bar "||"
    \break

    % A-String
    \clef treble \key c \major \stringMark "A-String"
      b4\th g'^3 c'\th a'^3 d'\th b'^3 e'^\etcMark c'' \bar "|" \newMeasure
      f' d'' g' e'' a' f'' b' g'' \bar "|" \newMeasure
      a''^3 c''\th g''^3 b'\th f''^3 a'\th e''^\etcMark g' \bar "|" \newMeasure
      d'' f' c'' e' b' d' a' c' \bar "||"
  }
}
