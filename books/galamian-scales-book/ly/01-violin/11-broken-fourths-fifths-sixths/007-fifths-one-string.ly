\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fifths on one string: source/01-violin.pdf p63
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % G string
    \clef treble \key c \major \positionMark "G"
      a4^1 e'^4 b^1 f'^4 c' g' d' a' \bar "|" \newMeasure
      e' b' f' c'' g' d'' a' e'' \bar "|" \newMeasure
      f''^4 b'^1 e''^4 a' d'' g' c'' f' \bar "|" \newMeasure
      b' e' a' d' g' c' f' b \bar "||"
    \break

    % D string
    \clef treble \key c \major \positionMark "D"
      e'4^1 b'^4 f'^1 c''^4 g' d'' a' e'' \bar "|" \newMeasure
      b' f'' c'' g'' d'' a'' e'' b'' \bar "|" \newMeasure
      c''' f'' b'' e'' a'' d'' g'' c'' \bar "|" \newMeasure
      f'' b' e'' a' d'' g' c'' f' \bar "||"
    \break

    % A string
    \clef treble \key c \major \positionMark "A"
      b'4^1 f''^4 c''^1 g''^4 d'' a'' e'' b'' \bar "|" \newMeasure
      f'' c''' g'' d''' a'' e''' b'' f''' \bar "|" \newMeasure
      g''' c''' f''' b'' e''' a'' d''' g'' \bar "|" \newMeasure
      c''' f'' b'' e'' a'' d'' g'' c'' \bar "||"
    \break

    % E string
    \clef treble \key c \major \positionMark "E"
      f''4^1 c'''^4 g''^1 d'''^4 a'' e''' b'' f''' \bar "|" \newMeasure
      c''' g''' d''' a''' \ottava #1 e''' b''' f''' c'''' \bar "|" \newMeasure
      d'''' g''' c'''' f''' b''' e''' a''' d''' \bar "|" \newMeasure
      \ottava #0 g''' c''' f''' b'' e''' a'' d''' g'' \bar "||"
  }
}
