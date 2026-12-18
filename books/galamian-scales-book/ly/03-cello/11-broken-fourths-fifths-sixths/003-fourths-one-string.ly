\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fourths on one string: source/03-cello.pdf p95
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % C-String
    \clef bass \key c \major \stringMark "C-String"
      d,4\th g,^3 e,\th a,^3 f,\th b,^3 g,^\etcMark c a, d b, e \bar "|" \newMeasure
      c f d g e a f b g c' a d' \bar "|" \newMeasure
      e'^3 b\th d'^3 a\th c'^3 g\th b^\etcMark f a e g d \bar "|" \newMeasure
      f c e b, d a, c g, b, f, a, e, \bar "||"
    \break

    % G-String
    \clef bass \key c \major \stringMark "G-String"
      a,4\th d^3 b,^1 e^4 c\th f^3 d^1 g^4 e^\etcMark a f b \bar "|" \newMeasure
      g c' a d' b e' c' f' d' g' e' a' \bar "|" \newMeasure
      b'^3 f'\th a'^4 e'^1 g'^3 d'\th f'^4 c'^1 e'^\etcMark b d' a \bar "|" \newMeasure
      c' g b f a e g d f c e b, \bar "||"
    \break

    % D-String
    \clef bass \key c \major \stringMark "D-String"
      e4^1 a^4 f^1 b^4 g^1 c'^4 a^\etcMark d' b e' c' f' \bar "|" \newMeasure
      \clef treble d' g' e' a' f' b' g' c'' a' d'' b' e'' \bar "|" \newMeasure
      f''^4 c''^1 e''^4 b'^1 d''^4 a'^1 c''^\etcMark g' b' f' a' e' \bar "|" \newMeasure
      \clef bass g' d' f' c' e' b d' a c' g b f \bar "||"
    \break

    % A-String
    \clef treble \key c \major \stringMark "A-String"
      b4\th e'^2 c'\th f'^3 d'\th g'^2 e'\th a'^3 f'^\etcMark b' g' c'' \bar "|" \newMeasure
      a' d'' b' e'' c'' f'' d'' g'' e'' a'' f'' b'' \bar "|" \newMeasure
      c'''^2 g''\th b''^3 f''\th a''^2 e''\th g''^3 d''\th f''^\etcMark c'' e'' b' \bar "|" \newMeasure
      d'' a' c'' g' b' f' a' e' g' d' f' c' \bar "||"
  }
}
