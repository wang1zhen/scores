\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch11-intervals.ily"

% Fourths on one string: source/01-violin.pdf p62
\score {
  \new Staff \absolute {
    \stemlessScales
    \chElevenSettings
    % G string: two fingerings
    \clef treble \key c \major \positionMark "G"
      a4 d'^4_3 b e'^3 c' f'_3 d' g'^3 e' a'_3 f' b'^3 \bar "|" \newMeasure
      g' c''_3 a' d''^3 b' e''_3 c'' f''^3 d'' g''_3 e'' a''^4 \bar "|" \newMeasure
      g''^3 d''^1_1 a'' e''^2 g''^4 d''_2 f'' c''^2 e'' b'_2 d'' a'^2 \bar "|" \newMeasure
      c'' g'_2 b' f'^2 a' e'_2 g' d'^2 f' c'_2 e' b^2 \bar "||"
    \break

    % D string: fingering 1)
    \clef treble \key c \major \positionMark "D" s2\rowLabel "1)"
      e'4 a'^4 f'^1 b' g'^1 c'' a'^1 d'' b'^1 e'' c''^1 f'' \bar "|" \newMeasure
      d''^1 g'' e''^1 a'' f''^1 b'' g''^1 c'''^3 a''^1 d'''^3 b''^2 e'''^4 \bar "|" \newMeasure
      d'''^3 a''^1 e'''^4 b''^2 d'''^3 a''^1 c'''^4 g''^1 b''^4 f''^1 a''^4 e''^1 \bar "|" \newMeasure
      g''^4 d'' f''^4 c'' e''^4 b' d''^4 a' c''^4 g' b'^4 f' \bar "||"
    \break

    % A string: fingerings 2) and 3)
    \clef treble \key c \major \positionMark "A" s2\rowLabel "2)"\rowLabelLow "3)"
      b'4 e''^3_4 c''^1_2 f''^3_4 d''^1_2 g''^3_4 e''^1_2 a''^3_4 f'' b''^3_4 g'' c'''^3_4 \bar "|" \newMeasure
      a'' d'''^3_4 b'' e'''^3_4 c''' f'''^3_4 d''' g'''^3_4 e''' a'''^3_4 f''' b'''^3_4 \bar "|" \newMeasure
      a'''^3_4 e'''_2 b'''^3_4 f'''^2_3 a'''^3_4 e'''^1_2 g'''^3_4 d'''^1_2 f'''^3 c'''^1_2 e'''^3 b''^1_2 \bar "|" \newMeasure
      d'''^3 a''^1_2 c'''^3 g''^1_2 b'' f''^1_2 a'' e''^1_2 g'' d''^1_2 f'' c''^1_2 \bar "||"
    \break

    % E string: fingering 4), extensions throughout
    \clef treble \key c \major \stringExtMark "E" s2\rowLabel "4)"
      f''4^1 b''^3 g''^2 c'''^4 a''^1 d'''^3 b''^2 e'''^4 c'''^1 f'''^3 d'''^2 g'''^4 \bar "|" \newMeasure
      \ottava #1 e'''^1 a'''^3 f'''^2 b'''^4 g'''^1 c''''^3 a'''^2 d''''^4 b'''^1 e''''^3 c''''^2 f''''^4 \bar "|" \newMeasure
      e''''^3 b'''^1 f''''^4 c''''^2 e''''^3 b'''^1 d''''^4 a'''^2 c''''^3 g'''^1 b'''^4 f'''^2 \bar "|" \newMeasure
      a'''^3 e'''^1 \ottava #0 g'''^4 d'''^2 f'''^3 c'''^1 e'''^4 b''^2 d'''^3 a''^1 c'''^4 g''^2 \bar "||"
  }
}
