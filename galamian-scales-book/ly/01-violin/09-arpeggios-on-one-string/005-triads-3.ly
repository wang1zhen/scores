\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p56 line 1
    \clef treble \key c \major
    % D major six-four
    a4 d'_1 fis'^1 a'_1 d''^1_2 fis''^2_3 a''^3_4 fis'' d'' a'^3 fis'_3 d'^4 \bar "|" \newMeasure
    % D minor six-four
    a4 d'_1 f'!^1 a'_1 d''^1_2 f''!^2_3 a''^3_4 f'' d'' a'^3 f'_3 d'^4 \bar "|" \newMeasure
    \break

    % p56 line 2
    \clef treble \key c \major
    % D diminished
    aes4 d'_1 f'^1 aes'_1 d''^1_2 f''^2_3 aes''^3_4 f'' d'' aes'^3_1 f'_3 d'\su "(3)" "4" \bar "|" \newMeasure
    % D augmented
    bes4^1_1 d'_1 fis'^1 bes'^3_1 d''^1_2 fis''^2_3 bes''^3_4 fis'' d'' bes'^3 fis'^1_3 d'^3 \bar "|" \newMeasure
    \break

    % p56 line 3
    \clef treble \key c \major
    % E-flat major six-four
    bes4^1 ees'_1 g'^1 bes'_1 ees''^1_2 g''^2_3 bes''^3_4 g'' ees'' bes'^3 g'_3 ees'^4 \bar "|" \newMeasure
    % E-flat minor six-four
    bes4_1 ees'_1 ges'^1 bes'_1 ees''^1_2 ges''^2_3 bes''^3_4 ges'' ees'' bes'^3 ges'_3 ees'^4 \bar "|" \newMeasure
    \break

    % p56 line 4
    \clef treble \key c \major
    % E-flat diminished
    a4 dis'_1 fis'^1 a'_1 dis''^1_2 fis''^2_3 a''^3_4 fis'' dis'' a'^3 fis'_3 dis'\su "(3)" "4" \bar "|" \newMeasure
    % E-flat augmented
    b4_1 ees'^1_3 g'_1 b'^1_2 ees''^3_3 g''^4_4 ees'' b' g'^3 ees'_3 b^2_1 g \bar "|" \newMeasure
    \break

    % p56 line 5
    \clef treble \key c \major
    % E major six
    gis4 b_1 e'!^1 gis'_1 b'^1_2 e''!^3_3 gis''^4_4 e'' b' gis'^3 e'_4 b^2 \bar "|" \newMeasure
    % E minor six
    g!4 b_1 e'^1 g'!_1 b'^1 e''^3_4 g''!\sd "0" "4" e''_4 b'_3 g'^3 e'_4 b^2 \bar "|" \newMeasure
    \break

    % p56 line 6
    \clef treble \key c \major
    % E diminished
    g4 bes_1 e'^1 g'_1 bes'^1_2 e''^3_4 g''^4\sd "0" "4" e''_4 bes'_2 g'^3_1 e'_4 bes^2 \bar "|" \newMeasure
    % E augmented
    gis4 c'_1 e'^1 gis'_1 c''^1_2 e''_3 gis''_4 e'' c'' gis'^3 e'_3 c'^3 \bar "|" \newMeasure
    \break

    % p56 line 7
    \clef treble \key c \major
    % F major six
    a4 c'_1 f'^1 a'_1 c''^1_2 f''^3_3 a''_4 f'' c'' a'^3 f'_4 c'^3 \bar "|" \newMeasure
    % F minor six
    aes4_1 c'_1 f'^1 aes'_1 c''^1_2 f''^3_3 aes''_4 f'' c'' aes'^3 f'_4 c'^3 \bar "|" \newMeasure
    \break

    % p56 line 8
    \clef treble \key c \major
    % F diminished
    aes4 b_2 f'^1_1 aes'_2 b'^1_3\extUp f''^3_2 aes''_3 f'' b'_3 aes'^3_2 f'_1 b^2_2 \bar "|" \newMeasure
    % F augmented
    a!4 cis'_1 f'^1_3 a'!_1 cis''^1_2 f''\su \markup \groupFinger "(2" "3"_3 a''!\su \markup \groupFinger "3)" "4"_4 f'' cis'' a'^3 f'_3 cis'^3 \bar "|" \newMeasure
    \break

    % p56 line 9
    \clef treble \key c \major
    % F-sharp major six
    ais4 cis'_1 fis'^1 ais'_1 cis''^1_2 fis''\su \markup \groupFinger "(2" "3"_3 ais''\su \markup \groupFinger "3)" "4"_4 fis'' cis'' ais'^3 fis'_4 cis'^3 \bar "|" \newMeasure
    % F-sharp minor six
    a!4 cis'_1 fis'^1 a'!_1 cis''^1_2 fis''\su \markup \groupFinger "(2" "3"_3 a''!\su \markup \groupFinger "3)" "4"_4 fis'' cis'' a'^3 fis'_4 cis'^3 \bar "|" \newMeasure
  }
}
