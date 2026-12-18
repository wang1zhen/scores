\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p92 line 1
    \clef alto \key c \major
    % G Major Six-four
    \barLabel "G Major Six-four" d4 g_1 b^1 d'_1 g'^1_2 b'^2_3 d''^3_4 b' g' d'^3 b_3 g^4 \bar "|" \newMeasure
    % G Minor Six-four
    \barLabel "G Minor Six-four" d4 g_1 bes^1 d'_1 g'^1_2 bes'^2_3 d''^3_4 bes' g' d'^3 bes_3 g^4 \bar "|" \newMeasure
    \break

    % p92 line 2
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" des4 g_1 bes^1 des'_1 g'^1_2 bes'^2_3 des''^3_4 bes' g' des'^3 bes_3 g\su "(3)" "4" \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" ees4^1_1 g_1 b!^1 ees'^3_1 g'^1_2 b'!^2_3 ees''^3_4 b' g' ees'^3 b^1_3 g^3 \bar "|" \newMeasure
    \break

    % p92 line 3
    \clef alto \key c \major
    % A-Flat Major Six-four
    \barLabel "A-Flat Major Six-four" ees4^1 aes_1 c'^1 ees'_1 aes'^1_2 c''^2_3 ees''^3_4 c'' aes' ees'^3 c'_3 aes^4 \bar "|" \newMeasure
    % A-Flat Minor Six-four
    \barLabel "A-Flat Minor Six-four" ees4_1 aes_1 ces'^1 ees'_1 aes'^1_2 ces''^2_3 ees''^3_4 ces'' aes' ees'^3 ces'_3 aes^4 \bar "|" \newMeasure
    \break

    % p92 line 4
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" d4 gis_1 b!^1 d'_1 gis'^1_2 b'!^2_3 d''^3_4 b' gis' d'^3 b_3 gis\su "(3)" "4" \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" e4_1 aes^1_3 c'_1 e'^1_2 aes'^3_3 c''^4_4 aes' e' c'^3 aes_3 e^2_1 c \bar "|" \newMeasure
    \break

    % p92 line 5
    \clef alto \key c \major
    % A Major Six
    \barLabel "A Major Six" cis4 e_1 a^1 cis'_1 e'^1_2 a'^3_3 cis''^3_4 a' e' cis'^3 a_4 e^2 \bar "|" \newMeasure
    % A Minor Six
    \barLabel "A Minor Six" c!4 e_1 a^1 c'!_1 e'^1 a'^3_4 c''!\sd "0" "4" a'_4 e'_3 c'^3 a_4 e^2 \bar "|" \newMeasure
    \break

    % p92 line 6
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" c4 ees_1 a^1 c'_1 ees'^1_2 a'^3_3 c''^4\sd "0" "4" a'_4 ees'_2 c'^3_1 a_4 ees^2 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" cis4 f_1 a^1 cis'_1 f'^1_2 a'_3 cis''_4 a' f' cis'^3 a_3 f^3 \bar "|" \newMeasure
    \break

    % p92 line 7
    \clef alto \key c \major
    % B-Flat Major Six
    \barLabel "B-Flat Major Six" d4 f_1 bes^1 d'_1 f'^1_2 bes'^3_3 d''_4 bes' f' d'^3 bes_4 f^3 \bar "|" \newMeasure
    % B-Flat Minor Six
    \barLabel "B-Flat Minor Six" des4_1 f_1 bes^1 des'_1 f'^1_2 bes'^3_3 des''_4 bes' f' des'^3 bes_4 f^3 \bar "|" \newMeasure
    \break

    % p92 line 8
    \clef alto \key c \major
    % Diminished
    \once \override Score.TextMark.Y-offset = #8 \barLabel "Diminished" des4 e_2 bes^1_1 des'_2 e'^1_3\extUp bes'^3_2 des''_3 bes' e'_3 des'^3_2 bes_1 e^2_2 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" d!4 fis_1 bes^1_3 d'!_1 fis'^1_2 bes'\su \markup \groupFinger "(2" "3"_3 d''!\su \markup \groupFinger "3)" "4"_4 bes' fis' d'^3 bes_3 fis^3 \bar "|" \newMeasure
    \break

    % p92 line 9
    \clef alto \key c \major
    % B Major Six
    \barLabel "B Major Six" dis4 fis_1 b^1 dis'_1 fis'^1_2 b'\su \markup \groupFinger "(2" "3"_3 dis''\su \markup \groupFinger "3)" "4"_4 b' fis' dis'^3 b_4 fis^3 \bar "|" \newMeasure
    % B Minor Six
    \barLabel "B Minor Six" d!4 fis_1 b^1 d'!_1 fis'^1_2 b'\su \markup \groupFinger "(2" "3"_3 d''!\su \markup \groupFinger "3)" "4"_4 b' fis' d'^3 b_4 fis^3 \bar "|" \newMeasure
  }
}
