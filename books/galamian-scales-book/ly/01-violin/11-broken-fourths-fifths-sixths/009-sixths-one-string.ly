\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Sixths on one string: source/01-violin.pdf p64
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % G string
    \clef treble \key c \major \positionMark "G"
      a4 f'^4 b^1 g'^4 c' a' d' b' \bar "|" \newMeasure
      e' c'' f' d'' g' e'' a' f'' \bar "|" \newMeasure
      g''^4 b' f''^4 a' e'' g' d'' f' \bar "|" \newMeasure
      c'' e' b' d' a' c' g' b \bar "||"
    \break

    % D string
    \clef treble \key c \major \positionMark "D"
      e'4 c''^4 f'^1 d''^4 g' e'' a' f'' \bar "|" \newMeasure
      b' g'' c'' a'' d'' b'' e'' c''' \bar "|" \newMeasure
      d'''^4 f''^1 c'''^4 e'' b'' d'' a'' c'' \bar "|" \newMeasure
      g'' b' f'' a' e'' g' d'' f' \bar "||"
    \break

    % A string
    \clef treble \key c \major \positionMark "A"
      b'4 g''^4 c''^1 a''^4 d'' b'' e'' c''' \bar "|" \newMeasure
      f'' d''' g'' e''' a'' f''' b'' g''' \bar "|" \newMeasure
      a'''^4 c'''^1 g'''^4 b'' f''' a'' e''' g'' \bar "|" \newMeasure
      d''' f'' c''' e'' b'' d'' a'' c'' \bar "||"
    \break

    % E string
    \clef treble \key c \major \positionMark "E"
      f''4^1 d'''^4 g''^1 e'''^4 a'' f''' b'' g''' \bar "|" \newMeasure
      \ottava #1 c''' a''' d''' b''' e''' c'''' f''' d'''' \bar "|" \newMeasure
      e'''' g''' d'''' f''' c'''' e''' b''' d''' \bar "|" \newMeasure
      \ottava #0 a''' c''' g''' b'' f''' a'' e''' g'' \bar "||"
  }
}
