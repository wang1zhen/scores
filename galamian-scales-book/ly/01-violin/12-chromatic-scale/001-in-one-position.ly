\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch12-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p65 line 1
    \clef treble \key c \major \positionMark "I" g4 gis^1_1 a^1_2 ais^2_1 b^2_2 c'^3_3 cis'^4_4
    d'^0_0 dis'^1_1 e'^1_2 f'^2_1 fis'^2_2 \bar "|" \newMeasure g'^3_3 gis'^4_4 a'^0_0 ais'^1_1
    b'^1_2 c''^2_1 cis''^2_2 d''^3_3 dis''^4_4 e''^0_0 f''^1_1 fis''^1_2 \bar "|"
    \newMeasure
    \break

    % p65 line 2
    \clef treble \key c \major g''4^2_3 ges''^1_2 f''^1_1 e''^0_0 ees''^4_4 d''^3_3 des''^2_2
    c''^2_1 b'^1_2 bes'^1_1 a'^0_0 aes'^4_4 \bar "|" \newMeasure g'^3_3 ges'^2_2 f'^2_1 e'^1_2
    ees'^1_1 d'^0_0 des'^4_4 c'^3_3 b^2_2 bes^2_1 a^1_2 aes^1_1 \bar "||"
    \newMeasure
    \break

    % p65 line 3
    \clef treble \key c \major a!4^1_2 ais^2_1 b^2_2 c'^3_3 cis'^4_4 d'^0_0 dis'^1_1 e'^1_2 f'^2_1
    fis'^2_2 g'^3_3 gis'^4_4 \bar "|" \newMeasure a'^0_0 ais'^1_1 b'^1_2 c''^2_1 cis''^2_2 d''^3_3
    dis''^4_4 e''^0_0 f''^1_1 fis''^1_2 g''^2_1 gis''^3_2 \bar "|"
    \newMeasure
    \break

    % p65 line 4
    \clef treble \key c \major a''4^4_3 aes''^3_2 g''^2_1 ges''^1_2 f''^1_1 e''^0_0 ees''^4_4
    d''^3_3 des''^2_2 c''^2_1 b'^1_2 bes'^1_1 \bar "|" \newMeasure a'^0_0 aes'^4_4 g'^3_3 ges'^2_2
    f'^2_1 e'^1_2 ees'^1_1 d'^0_0 des'^4_4 c'^3_3 b^2_2 bes^1_1 \bar "||"
    \newMeasure
    \break

    % p65 line 5
    \clef treble \key c \major \positionMark "II" b!4^1_1 c'^2_2 cis'^2_3 d'^3_1 dis'^3_2 e'^4_3
    f'^1_4 \stringUp "D" fis'^1_1 \crossIn "D" g'^2_2 gis'^2_3 a'^3_1 ais'^3_2 \bar "|" \newMeasure
    b'^4_3 c''^1_4 cis''^1_1 \crossIn "A" d''^2_2 dis''^2_3 e''^3_1 f''^3_2 fis''^4_3 g''^1_4
    gis''^1_1 \crossIn "E" a''^2_2 ais''^2_3 \bar "|"
    \newMeasure
    \break

    % p65 line 6
    \clef treble \key c \major b''4^3\sd "4" "(3)" bes''^2_3 a''^2_2 aes''^1_1 \crossOut g''^1_4
    ges''^4_3 f''^3_2 e''^3_1 ees''^2_3 d''^2_2 des''^1_1 \crossOut c''^1_4 \bar "|" \newMeasure
    b'^4_3 bes'^3_2 a'^3_1 aes'^2_3 g'^2_2 ges'^1_1 \crossOut f'^1_4 e'^4_3 ees'^3_2 d'^3_1
    des'^2_3 c'^2_2 \bar "|" \newMeasure \once \override NoteHead.duration-log = #0 b!1 \bar "||"
    \newMeasure
    \break
  }
}
