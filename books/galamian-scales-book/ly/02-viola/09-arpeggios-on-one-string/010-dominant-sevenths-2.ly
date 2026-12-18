\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p94 line 1
    \clef alto \key c \major
    % E-flat7
    des4_1 ees\su \markup \groupFinger "(2" "1" g\gu "4)"_1 bes^1 des'_1 ees'^1 g'^2_1 bes'^3_2 \bar "|" \newMeasure
    % E-flat7
    des''4^4_3 bes' g' ees'_2 des'^4 bes^3_3 g ees^2_2 \bar "|" \newMeasure
    % A-flat7
    c4 ees^1_2 ges_1 aes^1 c'_1 ees'^1\td "(2)" ges'^2_1 aes' \bar "|" \newMeasure
    \break

    % p94 line 2
    \clef alto \key c \major
    % A-flat7
    c''4^4_3 aes' ges' ees'\sd "3" "(2)" c'^4_1 aes_4 ges ees^2 \bar "|" \newMeasure
    % D-flat7
    des4_1 f^1 aes_1 ces'^1 des'_1 f'^1_3 aes'^2_2 ces''^3_3 \bar "|" \newMeasure
    % D-flat7
    des''4 ces'' aes' f'_3 des'^4 ces'_4 aes_3 f^3 \bar "|" \newMeasure
    \break

    % p94 line 3
    \clef alto \key c \major
    % G-flat7
    des4 fes^1 ges_1 bes^1 des'_1 fes'^1_2 ges'_1 bes'^3_2 \bar "|" \newMeasure
    % G-flat7
    des''4^4_3 bes' ges' fes'_2 des'^4_1 bes^3_4 ges^1 fes^2 \bar "|" \newMeasure
    % B7
    dis4^1_1 fis^1 a_1 b!^1 dis'_1 fis'^1_2 a'^2_1 b'! \bar "|" \newMeasure
    \break

    % p94 line 4
    \clef alto \key c \major
    % B7
    dis''4^4_3 b'_2 a' fis'_2 dis'^4_1 b_4 a fis^3 \bar "|" \newMeasure
    % E7
    d!4_1 e\su "(2)" "1" gis_1 b^1 d'!_1 e'^1 gis'^2_1 b'^3_2 \bar "|" \newMeasure
    % E7
    d''!4^4_3 b' gis' e'_2 d'!^4 b^3_3 gis e^2_2 \bar "|" \newMeasure
    \break

    % p94 line 5
    \clef alto \key c \major
    % A7
    cis4_1 e^1_2 g!_1 a^1 cis'_1 e'^1 g'!^2_2 a' \bar "|" \newMeasure
    % A7
    cis''4^4_4 a'_3 g' e'_3 cis'^4 a_4 g e^2 \bar "|" \newMeasure
    % D7
    d4 fis^1 a_1 c'!^1 d'_1 fis'^1_2 a'^2_2 c''!^3_3 \bar "|" \newMeasure
    \break

    % p94 line 6
    \clef alto \key c \major
    % D7
    d''4 c'' a'_2 fis'_3 d'^4 c'_4 a fis^3 \bar "|" \newMeasure
    % G7
    d4_1 f!^1 g_1 b^1 d'_1 f'!^1_2 g'_1 b'^3_2 \bar "|" \newMeasure
    % G7
    d''4^4_3 b' g' f'_2 d'^4_1 b^3_4 g f^2 \bar "|" \newMeasure
    \break

    % p94 line 7 (closing C major; E5, C5, G4 are natural harmonics of the C string)
    \clef alto \key c \major
    % C
    e4_2 c e^1 g_1 c'^1 e'_1 g'^1 c''^3_4 \bar "|" \newMeasure
    % C
    e''4\hxu "4"\sd "0" "4" c''^3\sd "(0)" "4" g'\sd "(0)" "3" e'^3 c'_4 g^3 e_2 g \bar "|" \newMeasure
    % end
    \once \override NoteHead.duration-log = #0 c1 \bar "||"
  }
}
