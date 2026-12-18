\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch12-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p66 line 5
    \clef treble \key c \major g4 gis^1_1 a^2_2 ais^1_3 b^2_1 c'^3_2 cis'^4_3 d'^0_0 dis'^1_1
    e'^2_2 f'^1_3 fis'^2_1 \bar "|" \newMeasure g'^3_2 gis'^4_3 a'^0_0 ais'^1_1 b'^2_2 c''^1_3
    cis''^2_1 d''^3_2 dis''^4_3 e''^0_0 f''^1_1 fis''^2_2 \bar "|"
    \newMeasure
    \break

    % p66 line 6
    \clef treble \key c \major g''4^1_3 gis''^2_1 a''^3_2 ais''^1_3 b''^2_1 c'''^3_2 cis'''^1_3
    d'''^2_1 dis'''^3_2 e'''^1_3 f'''^2_1 fis'''^3_2 \bar "|" \newMeasure \ottava #1 g'''^1_3
    gis'''^2_1 a'''^1_2 ais'''^2_3 b'''^1_1 c''''^2_2 cis''''^1_1 d''''^2_2 dis''''^1_1 e''''^2_2
    f''''^2_2 fis''''^3_3 \ottava #0 \bar "|"
    \newMeasure
    \break

    % p66 line 7
    \clef treble \key c \major \ottava #1 g''''4^3_3 ges''''^3_3 f''''^2_2 e''''^2_2 ees''''^1_1
    d''''^2_2 des''''^1_1 c''''^2_2 b'''^1_1 bes'''^3_2 a'''^2_1 aes'''^1_2 \bar "|" \newMeasure
    \ottava #0 g'''^3_1 ges'''^2_3 f'''^1_2 e'''^3_1 ees'''^2_3 d'''^1_2 des'''^3_1 c'''^2_3
    b''^1_2 bes''^3_1 a''^2_3 aes''^1_2 \bar "|"
    \newMeasure
    \break

    % p66 line 8
    \clef treble \key c \major g''4^3_1 ges''^2_2 f''^1_1 e''^0_0 ees''^4_3 d''^3_2 des''^2_1
    c''^1_3 b'^2_2 bes'^1_1 a'^0_0 aes'^4_3 \bar "|" \newMeasure g'^3_2 ges'^2_1 f'^1_3 e'^2_2
    ees'^1_1 d'^0_0 des'^4_3 c'^3_2 b^2_1 bes^1_3 a^2_2 aes^1_1 \bar "|" \newMeasure
    \once \override NoteHead.duration-log = #0 g1 \bar "||"
    \newMeasure
    \break
  }
}
