\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fourths in one position: source/01-violin.pdf p61
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % I / II
    \clef treble \key c \major \positionMark "I"
      a4\lowerLabel "" "II" d'\fingerR "4"_3 b\fingerRLow "1" e' c' f' d' g' e' a' f' b' \bar "|" \newMeasure
      g' c'' a' d'' b' e'' c'' f'' d'' g'' e'' a'' \bar "|" \newMeasure
      b'' f'' a'' e'' g'' d'' f'' c'' e'' b' d'' a' \bar "|" \newMeasure
      c'' g' b' f' a' e' g' d' f' c' e' b \bar "||"
    \break

    % III / IV
    \clef treble \key c \major \positionMark "III"
      c'4^1\lowerLabel "1" "IV" f'_3 d'_1 g' e' a' f' b' g' c'' a' d'' \bar "|" \newMeasure
      b' e'' c'' f'' d'' g'' e'' a'' f'' b'' g'' c''' \bar "|" \newMeasure
      d''' a'' c''' g'' b'' f'' a'' e'' g'' d'' f'' c'' \bar "|" \newMeasure
      e'' b' d'' a' c'' g' b' f' a' e' g' d' \bar "||"
    \break

    % V / VI
    \clef treble \key c \major \positionMark "V"
      e'4^1\lowerLabel "" "VI" a'_3 f'_1 b' g' c'' a' d'' b' e'' c'' f'' \bar "|" \newMeasure
      d'' g'' e'' a'' f'' b'' g'' c''' a'' d''' b'' e''' \bar "|" \newMeasure
      f''' c''' e''' b'' d''' a'' c''' g'' b'' f'' a'' e'' \bar "|" \newMeasure
      g'' d'' f'' c'' e'' b' d'' a' c'' g' b' f' \bar "||"
    \break

    % VII / VIII
    \clef treble \key c \major \positionMark "VII"
      g'4^1\lowerLabel "" "VIII" c''_3 a'_1 d'' b' e'' c'' f'' d'' g'' e'' a'' \bar "|" \newMeasure
      f'' b'' g'' c''' a'' d''' b'' e''' c''' f''' d''' g''' \bar "|" \newMeasure
      a''' e''' g''' d''' f''' c''' e''' b'' d''' a'' c''' g'' \bar "|" \newMeasure
      b'' f'' a'' e'' g'' d'' f'' c'' e'' b' d'' a' \bar "||"
  }
}
