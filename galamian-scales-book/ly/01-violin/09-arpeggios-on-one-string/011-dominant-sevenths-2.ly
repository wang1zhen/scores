\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch09-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p58 line 1
    \clef treble \key c \major
    % B-flat7
    aes4_1 bes\su \markup \groupFinger "(2" "1" d'\gu "4)"_1 f'^1 aes'_1 bes'^1 d''^2_1 f''^3_2 \bar "|" \newMeasure
    % B-flat7
    aes''4^4_3 f'' d'' bes'_2 aes'^4 f'^3_3 d' bes^2_2 \bar "|" \newMeasure
    % E-flat7
    g4 bes^1_2 des'_1 ees'^1 g'_1 bes'^1\td "(2)" des''^2_1 ees'' \bar "|" \newMeasure
    \break

    % p58 line 2
    \clef treble \key c \major
    % E-flat7
    g''4^4_3 ees'' des'' bes'\sd "3" "(2)" g'^4_1 ees'_4 des' bes^2 \bar "|" \newMeasure
    % A-flat7
    aes4_1 c'^1 ees'_1 ges'^1 aes'_1 c''^1_3 ees''^2_2 ges''^3_3 \bar "|" \newMeasure
    % A-flat7
    aes''4 ges'' ees'' c''_3 aes'^4 ges'_4 ees'_3 c'^3 \bar "|" \newMeasure
    \break

    % p58 line 3
    \clef treble \key c \major
    % D-flat7
    aes4 ces'^1 des'_1 f'^1 aes'_1 ces''^1_2 des''_1 f''^3_2 \bar "|" \newMeasure
    % D-flat7
    aes''4^4_3 f'' des'' ces''_2 aes'^4_1 f'^3_4 des'^1 ces'^2 \bar "|" \newMeasure
    % F-sharp7
    ais4^1_1 cis'^1 e'_1 fis'^1 ais'_1 cis''^1_2 e''^2_1 fis'' \bar "|" \newMeasure
    \break

    % p58 line 4
    \clef treble \key c \major
    % F-sharp7
    ais''4^4_3 fis''_2 e'' cis''_2 ais'^4_1 fis'_4 e' cis'^3 \bar "|" \newMeasure
    % B7
    a!4_1 b\su "(2)" "1" dis'_1 fis'^1 a'!_1 b'^1 dis''^2_1 fis''^3_2 \bar "|" \newMeasure
    % B7
    a''!4^4_3 fis'' dis'' b'_2 a'^4 fis'^3_3 dis' b^2_2 \bar "|" \newMeasure
    \break

    % p58 line 5
    \clef treble \key c \major
    % E7
    gis4_1 b^1_2 d'!_1 e'^1 gis'_1 b'^1 d''!^2_2 e'' \bar "|" \newMeasure
    % E7
    gis''4^4_4 e''_3 d'' b'_3 gis'^4 e'_4 d' b^2 \bar "|" \newMeasure
    % A7
    a4 cis'^1 e'_1 g'!^1 a'_1 cis''^1_2 e''^2_2 g''!^3_3 \bar "|" \newMeasure
    \break

    % p58 line 6
    \clef treble \key c \major
    % A7
    a''4 g'' e''_2 cis''_3 a'^4 g'_4 e' cis'^3 \bar "|" \newMeasure
    % D7
    a4_1 c'!^1 d'_1 fis'^1 a'_1 c''!^1_2 d''_1 fis''^3_2 \bar "|" \newMeasure
    % D7
    a''4^4_3 fis'' d'' c''_2 a'^4_1 fis'^3_4 d' c'^2 \bar "|" \newMeasure
    \break

    % p58 line 7 (closing G major; B5, G5, D5 are natural harmonics of the G string)
    \clef treble \key c \major
    % G
    b4_2 g b^1 d'_1 g'^1 b'_1 d''^1 g''^3_4 \bar "|" \newMeasure
    % G
    b''4\hxu "4"\sd "0" "4" g''^3\sd "(0)" "4" d''\sd "(0)" "3" b'^3 g'_4 d'^3 b_2 d' \bar "|" \newMeasure
    % end
    \once \override NoteHead.duration-log = #0 g1 \bar "||"
  }
}
