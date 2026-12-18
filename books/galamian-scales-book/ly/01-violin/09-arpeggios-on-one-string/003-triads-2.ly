\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p55 line 1
    \clef treble \key c \major
    % B-flat major
    bes4^1 d'_1 f'^1 bes'\tu "(3)"_1 d''^1_2 f''\gu "(2"_3 bes''\gu "3)"_4 f'' d'' bes'\su \markup \groupFinger "(3" "4" f'\gu "1)"_3 d'^3 \bar "|" \newMeasure
    % B-flat minor
    bes4 des'_1 f'^1 bes'_1 des''^1_2 f''\gu "(2"_3 bes''\gu "3)"_4 f'' des'' bes'^4 f'_3 des'^3 \bar "|" \newMeasure
    \break

    % p55 line 2
    \clef treble \key c \major
    % B-flat diminished
    bes4 des'_1 e'!^1_3 bes'^4_1 des''^1_2 e''!\gu "(2"_3 bes''\gu "3)"_4 e'' des'' bes'^4 e'^1_3 des'^3_1 \bar "|" \newMeasure
    % B-flat augmented
    bes4^1_1 d'!_1 fis'^1 bes'^3_1 d''!^1_2 fis''\gu "(2"_3 bes''\gu "3)"_4 fis'' d'' bes'^3 fis'^1_3 d'^3 \bar "|" \newMeasure
    \break

    % p55 line 3
    \clef treble \key c \major
    % B major
    b!4^1 dis'_1 fis'^1 b'!^3_1 dis''^1_2 fis''^2_3 b''!^3\hx "4" fis'' dis'' b'^3 fis'^1_3 dis'^3 \bar "|" \newMeasure
    % B minor
    b4 d'!_1 fis'^1 b'^3_1 d''!^1_2 fis''^2_3 b''^3\hx "4" fis'' d'' b'^3 fis'^1_3 d'^3 \bar "|" \newMeasure
    \break

    % p55 line 4
    \clef treble \key c \major
    % B diminished
    b4 d'_1 f'!^1 b'_1 d''^1_2 f''!^2_3 b''^3\hx "4" f'' d'' b'^4 f'_3 d'^3 \bar "|" \newMeasure
    % B augmented
    b4^1 dis'_1 g'^1_3 b'_1 dis''^1_2 g''^2_3 b''^3_4 g'' dis'' b'^3 g'_3 dis'^3_1 \bar "|" \newMeasure
    \break

    % p55 line 5
    \clef treble \key c \major
    % *C major
    \barLabel "*" c'4_1 e'_1 g'^1 c''^3_1 e''^1_2 g''^2_3 c'''^3_4 g'' e'' c''^3 g'^1_3 e'^3 \bar "|" \newMeasure
    % C minor
    c'4 ees'_1 g'^1 c''^3_1 ees''^1_2 g''^2_3 c'''^3_4 g'' ees'' c''^3 g'^1_3 ees'^3 \bar "|" \newMeasure
    \break

    % p55 line 6
    \clef treble \key c \major
    % C diminished
    c'4 ees'_1 ges'^1 c''\su "(3)" "4"_1 ees''^1_2 ges''^2_3 c'''^3_4 ges'' ees'' c''\su \markup \groupFinger "(3" "4" ges'\gu "1)"_3 ees'^3 \bar "|" \newMeasure
    % C augmented
    c'4 e'!_1 gis'^1 c''^3_1 e''!^1_2 gis''^2_3 c'''^3_4 gis'' e'' c''^3 gis'^1\sd "3" "(4)" e'\su "(2)" "3" \bar "|" \newMeasure
    \break

    % p55 line 7 (starts on the third F4 and drops to the root, as printed; viola likewise)
    \clef treble \key c \major
    % D-flat major
    f'4^3_3 des' f'^1 aes'_1 des''^1_2 f''^2_3 aes''^3_4 f'' des'' aes'^3 f'_3 des'\su "(4)" "3" \bar "|" \newMeasure
    % D-flat minor
    aes4^1\extUp des'\su "(4)" "3"_1 fes'^1_2 aes'_1 des''^1_2 fes''^2_3 aes''^3_4 fes'' des'' aes'^3_1 fes'_2 des'\su "(4)" "3"_1 \bar "|" \newMeasure
    \break

    % p55 line 8
    \clef treble \key c \major
    % C-sharp diminished
    g4 cis'_1 e'^1 g'_1 cis''^1_3 e''^2_4 g''^3\sd "0" "4" e''_4 cis''_3 g'^3_1 e'_3 cis'^3 \bar "|" \newMeasure
    % C-sharp augmented
    a4 cis'_1 f'^1_3 a'_1 cis''^1_2 f''^2_3 a''^3_4 f'' cis'' a'^3 f'_3 cis'^3 \bar "|" \newMeasure
  }
}
