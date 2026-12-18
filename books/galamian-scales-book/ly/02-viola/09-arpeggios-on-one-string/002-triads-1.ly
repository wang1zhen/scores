\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p90 line 1
    \clef alto \key c \major
    % C Major/C
    \barLabel \markup \left-column { "C Major" "C" } c4 e^2_1 g^1 c'_1 e'^1_2 g'_3 c''^4_4 g' e' c'^4 g_3 e^2 \bar "|" \newMeasure
    % C Minor
    \barLabel "C Minor" c4 ees_1 g^1 c'_1 ees'^1_2 g'_3 c''_4 g' ees' c'^4 g_3 ees^2 \bar "|" \newMeasure
    \break

    % p90 line 2
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" c4 ees_1 ges^1 c'_1 ees'^1_3 ges'_4 c''\sd "0" "4" ges'_4 ees' c'^4 ges_3 ees^2 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" c4 e!_1 gis^1 c'^3_1 e'!^1_2 gis'_3 c''_4 gis' e' c'^3 gis_3 e^2 \bar "|" \newMeasure
    \break

    % p90 line 3
    \clef alto \key c \major
    % D-Flat Major
    \barLabel "D-Flat Major" des4 f_1 aes^1 des'_1 f'^1_2 aes'_3 des''_4 aes' f' des'^4 aes_3 f^3 \bar "|" \newMeasure
    % D-Flat Minor
    \barLabel "D-Flat Minor" des4 fes_1 aes^1 des'_1 fes'^1_2 aes'_3 des''_4 aes' fes' des'^4 aes_3 fes^3 \bar "|" \newMeasure
    \break

    % p90 line 4
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" des4 fes_1 g!^1_3 des'_1 fes'^1_2 g'!^3_3 des''_4 g' fes' des'^4 g_3 fes^3 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" des4 f!_1 a^1 des'^3_1 f'!^1_2 a'_3 des''_4 a' f' des'^3 a^1_3 f^3 \bar "|" \newMeasure
    \break

    % p90 line 5
    \clef alto \key c \major
    % D Major
    \barLabel "D Major" d!4 fis_1 a^1 d'!_1 fis'^1_2 a'\gu "(2"_3 d''!\gu "3)"_4 a' fis' d' a_3 fis^3 \bar "|" \newMeasure
    % D Minor
    \barLabel "D Minor" d4 f!_1 a^1 d'_1 f'!^1_2 a'\gu "(2"_3 d''\gu "3)"_4 a' f' d' a_3 f^3 \bar "|" \newMeasure
    \break

    % p90 line 6
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" d4 f_1 aes^1 d'_1 f'^1_2 aes'_3 d''_4 aes' f' d'^4 aes_3 f^3 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" d4 fis_1 bes^1_3 d'_1 fis'^1_2 bes'_3 d''_4 bes' fis' d'^3 bes_3 fis^3_1 \bar "|" \newMeasure
  }
}
