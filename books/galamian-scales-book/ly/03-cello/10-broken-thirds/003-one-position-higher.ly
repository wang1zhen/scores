\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p80: higher positions
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    % line 1
    \clef bass \key c \major c4^\thumbSign e^2 d^1 f^3 e^2 g^\thumbSign
    f^3 a^1 g^\thumbSign b^2 a^1 c'^3 \bar "|"
    \clef tenor b^\etcMark d' c' e' d' f'
    e' g' f' a' g' b' \bar "|"
    c'' a' b' g' a' f'
    g' e' f' d' e' c' \bar "|"
    \clef bass d' b c' a b g
    a f g e f d \bar "||"
    \break
    % line 2
    \clef bass \key c \major d4^\thumbSign f^2 e^1 g^3 f^2 a^\thumbSign
    g^3 b^1 a^\thumbSign c'^2 b^1 d'^3 \bar "|"
    \clef treble c'^2 e'^\thumbSign d'^3 f'^1 e'^\thumbSign g'^2
    f'^1 a'^3 g'^2 b'^\thumbSign a'^3 c''^1 \bar "|"
    d''^2 b'^\thumbSign c''^1 a'^3 b'^\thumbSign g'^2
    a'^3 f'^1 g'^2 e'^\thumbSign f'^1 d'^3 \bar "|"
    \clef bass e'^\thumbSign c'^2 d'^3 b^1 c'^2 a^\thumbSign
    b^1 g^3 a^\thumbSign f^2 g^3 e^1 \bar "||"
  }
}
