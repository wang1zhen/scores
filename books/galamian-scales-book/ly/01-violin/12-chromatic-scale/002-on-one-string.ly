\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch12-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p66 line 1
    \clef treble \key c \major \positionMark "G" g4 gis^1_1 a^1_2 ais^2_1 b^1_2 c'^2_3 cis'^1_1
    d'^2_2 dis'^1_3 e'^2_1 f'^1_2 fis'^2_3 \bar "|" \newMeasure g'^1_1 gis'^2_2 a'^1_3 ais'^2_1
    b'^1_2 c''^2_3 cis''^1_2 d''^2_3 dis''^1_2 e''^2_3 f''^2_2 fis''^3_3 \bar "|"
    \newMeasure
    \break

    % p66 line 2
    \clef treble \key c \major g''4^3_3 ges''^3_3 f''^2_2 e''^2_3 ees''^1_2 d''^2_1 des''^1_3
    c''^2_2 b'^1_1 bes'^2_3 a'^1_2 aes'^2_1 \bar "|" \newMeasure g'^1_3 ges'^3_2 f'^2_1 e'^1_3
    ees'^3_2 d'^2_1 des'^1_3 c'^3_2 b^2_1 bes^1_3 a^2_2 aes^1_1 \bar "|" \newMeasure
    \once \override NoteHead.duration-log = #0 g1 \bar "||"
    \newMeasure
    \break

    % p66 line 3
    \clef treble \key c \major \positionMark "E" e''4^0 f''^1_1
    fis''\su \markup \groupFinger "(2" "1"_2 g''\su \markup \groupFinger "3)" "2"_1 gis''^1_2
    a''^2_1 ais''^2_2 b''^3_1 c'''^1_2 cis'''^2_1 d'''^2_2 dis'''^3_1 \bar "|" \newMeasure
    \ottava #1 e'''^1_2 f'''^2_3 fis'''^2_2 g'''^3_3 gis'''^1_2 a'''^2_3 ais'''^2_2 b'''^3_3
    c''''^1_2 cis''''^2_3 d''''^2_2 dis''''^3_3 \ottava #0 \bar "|"
    \newMeasure
    \break

    % p66 line 4
    \clef treble \key c \major \ottava #1 e''''4^3_3 ees''''^3_3 d''''^2_2 des''''^2_3 c''''^1_2
    b'''^3_3 bes'''^2_2 a'''^1_3 aes'''^4_2 g'''^3_3 ges'''^2_2 f'''^1_3 \bar "|" \newMeasure
    \ottava #0 e'''^4_2 ees'''^3_1 d'''^2_3 des'''^1_2 c'''^4_1 b''^3_3 bes''^2_2 a''^1_1 aes''^4_3
    g''^3_2 ges''^2_1 f''^1_1 \bar "|" \newMeasure \once \override NoteHead.duration-log = #0 e''1
    \bar "||"
    \newMeasure
    \break
  }
}
