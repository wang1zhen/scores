\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p80: lower positions
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    % line 1
    \clef bass \key c \major d,4^\thumbSign f,^2 e,^1 g,^3 f,^2 a,^\thumbSign
    g,^3 b,^1 a,^\thumbSign c^2 b,^1 d^3 \bar "|"
    c^2 e^\thumbSign d^3 f^1 e^\thumbSign g^2
    f^1 a^3 g^2 b^\thumbSign a^3 c'^1 \bar "|"
    d'^2 b^\thumbSign c'^1 a^3 b^\thumbSign g^2
    a^3 f^1 g^2 e^\thumbSign f^1 d^3 \bar "|"
    e^\thumbSign c^2 d^3 b,^1 c^2 a,^\thumbSign
    b,^1 g,^3 a,^\thumbSign f,^2 g,^3 e,^1 \bar "||"
    \break
    % line 2
    \clef bass \key c \major f,4^\thumbSign a,^2 g,^1 b,^3 a,^2 c^\thumbSign
    b,^3 d^1 c^\thumbSign e^2 d^1 f^3 \bar "|"
    e^2 g^\thumbSign f^3 a^1 g^\thumbSign b^2
    a^1 c'^3 b^2 d'^\thumbSign c'^3 e'^1 \bar "|"
    f'^2 d'^\thumbSign e'^1 c'^3 d'^\thumbSign b^2
    c'^3 a^1 b^2 g^\thumbSign a^1 f^3 \bar "|"
    g^\thumbSign e^2 f^3 d^1 e^2 c^\thumbSign
    d^1 b,^3 c^\thumbSign a,^2 b,^3 g,^1 \bar "||"
    \break
    % line 3
    \clef bass \key c \major a,4^\thumbSign c^2 b,^1 d^3 c^2 e^\thumbSign
    d^3 f^1 e^\thumbSign g^2 f^1 a^3 \bar "|"
    g^\etcMark b a c' b d'
    c' e' d' f' e' g' \bar "|"
    a' f' g' e' f' d'
    e' c' d' b c' a \bar "|"
    b g a f g e
    f d e c d b, \bar "||"
  }
}
