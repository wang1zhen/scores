\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fifths on one string: source/02-viola.pdf p88
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % C string
    \clef alto \key c \major \positionMark "C"
      d4^1 a^4 e^1 b^4 f c' g d' \bar "|" \newMeasure
      a e' b f' c' g' d' a' \bar "|" \newMeasure
      b'^4 e'^1 a'^4 d' g' c' f' b \bar "|" \newMeasure
      e' a d' g c' f b e \bar "||"
    \break

    % G string
    \clef alto \key c \major \positionMark "G"
      a4^1 e'^4 b^1 f'^4 c' g' d' a' \bar "|" \newMeasure
      e' b' f' c'' g' d'' a' e'' \bar "|" \newMeasure
      f'' b' e'' a' d'' g' c'' f' \bar "|" \newMeasure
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
  }
}
