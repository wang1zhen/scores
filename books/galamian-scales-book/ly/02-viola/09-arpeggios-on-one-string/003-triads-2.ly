\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p91 line 1
    \clef alto \key c \major
    % E-Flat Major
    \barLabel "E-Flat Major" ees4^1 g_1 bes^1 ees'\tu "(3)"_1 g'^1_2 bes'\gu "(2"_3 ees''\gu "3)"_4 bes' g' ees'\su \markup \groupFinger "(3" "4" bes\gu "1)"_3 g^3 \bar "|" \newMeasure
    % E-Flat Minor
    \barLabel "E-Flat Minor" ees4 ges_1 bes^1 ees'_1 ges'_2 bes'\gu "(2"_3 ees''\gu "3)"_4 bes' ges' ees'^4 bes_3 ges^3 \bar "|" \newMeasure
    \break

    % p91 line 2
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" ees4^1 ges_1 a!^1 ees'^3_1 ges'^1_2 a'!\gu "(2"_3 ees''\gu "3)"\hx "4" a' ges' ees'^3 a^1_3 ges^3 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" ees4 g_1 b!^1 ees'^3_1 g'^1_2 b'!\gu "(2"_3 ees''\gu "3)"\hx "4" b' g' ees'^3 b^1_3 g^3 \bar "|" \newMeasure
    \break

    % p91 line 3
    \clef alto \key c \major
    % E Major
    \barLabel "E Major" e!4^1 gis_1 b!^1 e'!^3_1 gis'^1_2 b'!^2_3 e''!^3\hx "4" b' gis' e'^3 b^1_3 gis^3 \bar "|" \newMeasure
    % E Minor
    \barLabel "E Minor" e4^1 g!_1 b!^1_3 e'_1 g'!^1_2 b'!^2_3 e''^3_4 b' g' e'^3 b_3 g^3_1 \bar "|" \newMeasure
    \break

    % p91 line 4
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" e4 g_1 bes^1 e'_1 g'^1_2 bes'^2_3 e''^3\hx "4" bes' g' e'^4 bes_3 g^3 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" e4^1 gis_1 c'^1_3 e'_1 gis'^1_2 c''^2_3 e''^3_4 c'' gis' e'^3 c'_3 gis^3 \bar "|" \newMeasure
    \break

    % p91 line 5
    \clef alto \key c \major
    % F Major
    \barLabel "F Major" f4_1 a_1 c'^1 f'^3_1 a'^1_2 c''^2_3 f''^3_4 c'' a' f'^3 c'^1_3 a^3 \bar "|" \newMeasure
    % F Minor
    \barLabel "F Minor" f4 aes_1 c'^1 f'^3_1 aes'^1_2 c''^2_3 f''^3_4 c'' aes' f'^3 c'^1_3 aes^3 \bar "|" \newMeasure
    \break

    % p91 line 6
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" f4 aes_1 ces'^1 f'\su "(3)" "4"_1 aes'^1_2 ces''^2_3 f''^3_4 ces'' aes' f'\su \markup \groupFinger "(3" "4" ces'\gu "1)"_3 aes^3 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" f4 a_1 cis'^1 f'^3_1 a'^1_2 cis''^2_3 f''^3_4 cis'' a' f'^3 cis'\sd "3" "(4)" a\su "(2)" "3" \bar "|" \newMeasure
    \break

    % p91 line 7
    \clef alto \key c \major
    % F-Sharp Major
    \barLabel "F-Sharp Major" fis4^3_3 ais cis'^1 fis'_1 ais'^1_2 cis''^2_3 fis''^3_4 cis'' ais' fis'^3 cis'_3 ais\su "(4)" "3" \bar "|" \newMeasure
    % F-Sharp Minor
    \once \override Score.TextMark.Y-offset = #8 \barLabel "F-Sharp Minor" fis4^1\extUp a!\su "(4)" "3"_1 cis'^1_2 fis'_1 a'!^1_2 cis''^2_3 fis''^3_4 cis'' a' fis'^3_1 cis'_2 a\su "(4)" "3"_1 \bar "|" \newMeasure
    \break

    % p91 line 8
    \clef alto \key c \major
    % Diminished
    \barLabel "Diminished" fis4_1 a^1 c'_1 fis'^1_3 a'^2_4 c''^3\sd "0" "4" fis'' c'' a'_4 fis'_3 c'^3_1 a_3 \bar "|" \newMeasure
    % Augmented
    \barLabel "Augmented" fis4_1 ais^1_3 cisis'_1 fis'^1_2 ais'^2_3 cisis''^3_4 fis'' cisis'' ais' fis' cisis'^3 ais_3 \bar "|" \newMeasure
  }
}
