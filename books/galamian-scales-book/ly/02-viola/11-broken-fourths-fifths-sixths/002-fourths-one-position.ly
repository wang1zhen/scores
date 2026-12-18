\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fourths in one position: source/02-viola.pdf p71
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % I / II
    \clef alto \key c \major \positionMark "I"
      d4\lowerLabel "" "II" g\fingerR "4"_3 e\fingerRLow "1" a f b g c' a d' b e' \bar "|" \newMeasure
      c' f' d' g' e' a' f' b' g' c'' a' d'' \bar "|" \newMeasure
      e'' b' d'' a' c'' g' b' f' a' e' g' d' \bar "|" \newMeasure
      f' c' e' b d' a c' g b f a e \bar "||"
    \break

    % III / IV
    \clef alto \key c \major \positionMark "III"
      f4^1\lowerLabel "1" "IV" b_3 g_1 c' a d' b e' c' f' d' g' \bar "|" \newMeasure
      e' a' f' b' g' c'' a' d'' b' e'' c'' f'' \bar "|" \newMeasure
      g'' d'' f'' c'' e'' b' d'' a' c'' g' b' f' \bar "|" \newMeasure
      a' e' g' d' f' c' e' b d' a c' g \bar "||"
    \break

    % V / VI
    \clef alto \key c \major \positionMark "V"
      a4^1\lowerLabel "" "VI" d'_3 b_1 e' c' f' d' g' e' a' f' b' \bar "|" \newMeasure
      g' c'' a' d'' b' e'' c'' \clef treble f'' d'' g'' e'' a'' \bar "|" \newMeasure
      b'' f'' a'' e'' g'' d'' f'' c'' e'' \clef alto b' d'' a' \bar "|" \newMeasure
      c'' g' b' f' a' e' g' d' f' c' e' b \bar "||"
    \break

    % VII / VIII
    \clef alto \key c \major \positionMark "VII"
      c'4^1\lowerLabel "" "VIII" f'_3 d'_1 g' e' a' f' b' g' c'' a' d'' \bar "|" \newMeasure
      b' e'' c'' f'' d'' \clef treble g'' e'' a'' f'' b'' g'' c''' \bar "|" \newMeasure
      d''' a'' c''' g'' b'' f'' a'' e'' g'' d'' \clef alto f'' c'' \bar "|" \newMeasure
      e'' b' d'' a' c'' g' b' f' a' e' g' d' \bar "||"
  }
}
