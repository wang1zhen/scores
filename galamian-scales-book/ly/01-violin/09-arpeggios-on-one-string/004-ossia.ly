\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

% p55 Ossia for the C group (marked * in the line above): the triads from
% the open G string; the diminished triad starts on its third.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key c \major
    % C major six-four
    g4 c'^2_1 e'^1 g'_1 c''^1_2 e''^2_3 g''^3_4 e'' c'' g'^3 e'_3 c'^2 \bar "|" \newMeasure
    % C minor six-four
    g4 c'_1 ees'^1 g'_1 c''^1_2 ees''^2_3 g''^3_4 ees'' c'' g'^3 ees'_3 c'^2 \bar "|" \newMeasure
    % C diminished
    ees'4 c' ees'^1 ges'_4 c''^1_2 ees''^2_3 ges''^3_4 ees'' c'' ges'^3_4 ees'_3 c'^3 \bar "|" \newMeasure
    % C augmented six-four
    aes4 c'_1 e'!^1 aes'^3_1 c''_2 e''!^2_3 aes''^3_4 e'' c'' aes'^3 e'_3 c'^3 \bar "|" \newMeasure
    % D-flat major six-four
    aes4 des'_1 f'^1 aes'_1 des''^1_2 f''^2_3 aes'' s4^\etcMark
  }
}
