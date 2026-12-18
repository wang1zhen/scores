\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p57 dom line 1
    \clef treble \key c \major
    % G7
    \barLabel "G" g4 b^1\fr "2" "(1" d'\fr "1" "2" f'^1\fr "" "4)" g'_1 b'^1_3 d''^2_2 f''^3_3 \bar "|" \newMeasure
    % G7
    g''4^4 f'' d'' b'_3 g'^4 f'_4 d' b^2_1 \bar "|" \newMeasure
    % C7
    g4 bes^1_1 c' e'^1 g'_1 bes'^1_2 c''_1 e''^3_2 \bar "|" \newMeasure
    \break

    % p57 dom line 2
    \clef treble \key c \major
    % C7
    g''4^4_3 e'' c'' bes'_2 g'^4_1 e'^3_4 c' bes^2 \bar "|" \newMeasure
    % F7
    a4_1 c'^1 ees'_1 f'^1 a'_1 c''^1_2 ees''^2_1 f'' \bar "|" \newMeasure
    % F7
    a''4^4_3 f''_2 ees'' c''_2 a'^4_1 f'_4 ees' c'^3 \bar "|" \newMeasure
  }
}
