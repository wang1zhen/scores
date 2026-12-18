\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fifths on one string: source/03-cello.pdf p96
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % C-String
    \clef bass \key c \major \stringMark "C-String"
      d,4\th a,^3 e,\th b,^3 f,\th c^3 g,^\etcMark d \bar "|" \newMeasure
      a, e b, f c g d a \bar "|" \newMeasure
      b^3 e\th a^3 d\th g^3 c\th f^\etcMark b, \bar "|" \newMeasure
      e a, d g, c f, b, e, \bar "||"
    \break

    % G-String
    \clef bass \key c \major \stringMark "G-String"
      a,4\th e^3 b,\th f^3 c\th g^3 d^\etcMark a \bar "|" \newMeasure
      e b f c' g d' a e' \bar "|" \newMeasure
      f'^3 b\th e'^3 a\th d'^3 g\th c'^\etcMark f \bar "|" \newMeasure
      b e a d g c f b, \bar "||"
    \break

    % D-String
    \clef bass \key c \major \stringMark "D-String"
      e4\th b^3 f\th c'^3 g\th d'^3 a^\etcMark e' \bar "|" \newMeasure
      \clef treble b f' c' g' d' a' e' b' \bar "|" \newMeasure
      c''^3 f'\th b'^3 e'\th a'^3 d'\th g'^\etcMark c' \bar "|" \newMeasure
      \clef bass f' b e' a d' g c' f \bar "||"
    \break

    % A-String
    \clef treble \key c \major \stringMark "A-String"
      b4\th f'^3 c'\th g'^3 d'\th a'^3 e'^\etcMark b' \bar "|" \newMeasure
      f' c'' g' d'' a' e'' b' f'' \bar "|" \newMeasure
      g''^3 c''\th f''^3 b'\th e''^3 a'\th d''^\etcMark g' \bar "|" \newMeasure
      c'' f' b' e' a' d' g' c' \bar "||"
  }
}
