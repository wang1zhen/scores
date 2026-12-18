\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fourths on one string: source/02-viola.pdf p87
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % C string: two fingerings
    \clef alto \key c \major \positionMark "C"
      d4 g^4_3 e a^3 f b_3 g c'^3 a d'_3 b e'^3 \bar "|" \newMeasure
      c' f'_3 d' g'^3 e' a'_3 f' b'^3 g' c''_3 a' d''^4 \bar "|" \newMeasure
      c''^3 g'^1_1 d'' a'^2 c''^4 g'_2 b' f'^2 a' e'_2 g' d'^2 \bar "|" \newMeasure
      f' c'_2 e' b^2 d' a_2 c' g^2 b f_2 a e^2 \bar "||"
    \break

    % G string: fingering 1)
    \clef alto \key c \major \positionMark "G" s2\rowLabel "1)"
      a4 d'^4 b^1 e' c'^1 f' d'^1 g' e'^1 a' f'^1 b' \bar "|" \newMeasure
      g'^1 c'' a'^1 d'' b'^1 e'' c''^1 f''^3 d''^1 g''^3 e''^2 a''^4 \bar "|" \newMeasure
      g''^3 d''^1 a''^4 e''^2 g''^3 d''^1 f''^4 c''^1 e''^4 b'^1 d''^4 a'^1 \bar "|" \newMeasure
      c''^4 g' b'^4 f' a'^4 e' g'^4 d' f'^4 c' e'^4 b \bar "||"
    \break

    % D string: fingerings 2) and 3)
    \clef treble \key c \major \positionMark "D" s2\rowLabel "2)"\rowLabelLow "3)"
      e'4 a'^3_4 f'^1_2 b'^3_4 g'^1_2 c''^3_4 a'^1_2 d''^3_4 b' e''^3_4 c'' f''^3_4 \bar "|" \newMeasure
      d'' g''^3_4 e'' a''^3_4 f'' b''^3_4 g'' c'''^3_4 a'' d'''^3_4 b'' e'''^3_4 \bar "|" \newMeasure
      d'''^3_4 a''_2 e'''^3_4 b''^2_3 d'''^3_4 a''^1_2 c'''^3_4 g''^1_2 b''^3 f''^1_2 a''^3 e''^1_2 \bar "|" \newMeasure
      g''^3 d''^1_2 f''^3 c''^1_2 e'' b'^1_2 d'' a'^1_2 c'' g'^1_2 b' f'^1_2 \bar "||"
    \break

    % A string: fingering 4), extensions throughout
    \clef treble \key c \major \stringExtMark "A" s2\rowLabel "4)"
      b'4^1 e''^3 c''^2 f''^4 d''^1 g''^3 e''^2 a''^4 f''^1 b''^3 g''^2 c'''^4 \bar "|" \newMeasure
      a''^1 d'''^3 b''^2 e'''^4 c'''^1 f'''^3 d'''^2 g'''^4 e'''^1 a'''^3 f'''^2 b'''^4 \bar "|" \newMeasure
      a'''^3 e'''^1 b'''^4 f'''^2 a'''^3 e'''^1 g'''^4 d'''^2 f'''^3 c'''^1 e'''^4 b''^2 \bar "|" \newMeasure
      d'''^3 a''^1 c'''^4 g''^2 b''^3 f''^1 a''^4 e''^2 g''^3 d''^1 f''^4 c''^2 \bar "||"
  }
}
