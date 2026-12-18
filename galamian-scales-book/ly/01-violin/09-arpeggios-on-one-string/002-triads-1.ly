\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p54 line 1
    \clef treble \key c \major
    % G major
    \barLabel "G" g4 b^2_1 d'^1 g'_1 b'^1_2 d''_3 g''^4_4 d'' b' g'^4 d'_3 b^2 \bar "|" \newMeasure
    % G minor
    g4 bes_1 d'^1 g'_1 bes'^1_2 d''_3 g''_4 d'' bes' g'^4 d'_3 bes^2 \bar "|" \newMeasure
    \break

    % p54 line 2
    \clef treble \key c \major
    % G diminished
    g4 bes_1 des'^1 g'_1 bes'^1_3 des''_4 g''\sd "0" "4" des''_4 bes' g'^4 des'_3 bes^2 \bar "|" \newMeasure
    % G augmented
    g4 b!_1 dis'^1 g'^3_1 b'!^1_2 dis''_3 g''_4 dis'' b' g'^3 dis'^1_3 b^2 \bar "|" \newMeasure
    \break

    % p54 line 3
    \clef treble \key c \major
    % A-flat major
    aes4 c'_1 ees'^1 aes'_1 c''^1_2 ees''_3 aes''_4 ees'' c'' aes'^4 ees'_3 c'^3 \bar "|" \newMeasure
    % A-flat minor
    aes4 ces'_1 ees'^1 aes'_1 ces''^1_2 ees''_3 aes''_4 ees'' ces'' aes'^4 ees'_3 ces'^3 \bar "|" \newMeasure
    \break

    % p54 line 4
    \clef treble \key c \major
    % A-flat diminished
    aes4 ces'_1 d'!^1_3 aes'_1 ces''^1_2 d''!^3_3 aes''_4 d'' ces'' aes'^4 d'_3 ces'^3_1 \bar "|" \newMeasure
    % A-flat augmented
    aes4 c'!_1 e'^1 aes'^3_1 c''!^1_2 e''_3 aes''_4 e'' c'' aes'^3 e'^1_3 c'^3 \bar "|" \newMeasure
    \break

    % p54 line 5
    \clef treble \key c \major
    % A major
    a!4 cis'_1 e'^1 a'!_1 cis''^1_2 e''\gu "(2"_3 a''!\gu "3)"_4 e'' cis'' a'^4 e'_3 cis'^3 \bar "|" \newMeasure
    % A minor
    a4 c'!_1 e'^1 a'_1 c''!^1_2 e''\gu "(2"_3 a''\gu "3)"_4 e'' c'' a'^4 e'_3 c'^3 \bar "|" \newMeasure
    \break

    % p54 line 6
    \clef treble \key c \major
    % A diminished
    a4 c'_1 ees'^1 a'_1 c''^1_2 ees''_3 a''_4 ees'' c'' a'^4 ees'_3 c'^3 \bar "|" \newMeasure
    % A augmented
    a4 cis'_1 f'^1_3 a'_1 cis''^1_2 f''_3 a''_4 f'' cis'' a'^3 f'_3 cis'^3_1 \bar "|" \newMeasure
  }
}
