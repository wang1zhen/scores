\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch12-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p69 line 1
    \clef alto \key c \major \positionMark "I" c4 cis^1_1 d^1_2 dis^2_1 e^2_2 f^3_3 fis^4_4 g^0_0
    gis^1_1 a^1_2 bes^2_1 b^2_2 \bar "|" \newMeasure c'^3_3 cis'^4_4 d'^0_0 dis'^1_1 e'^1_2 f'^2_1
    fis'^2_2 g'^3_3 gis'^4_4 a'^0_0 bes'^1_1 b'^1_2 \bar "|"
    \newMeasure
    \break

    % p69 line 2
    \clef alto \key c \major c''4^2_3 ces''^1_2 bes'^1_1 a'^0_0 aes'^4_4 g'^3_3 ges'^2_2 f'^2_1 e'^1_2
    ees'^1_1 d'^0_0 des'^4_4 \bar "|" \newMeasure c'^3_3 ces'^2_2 bes^2_1 a^1_2 aes^1_1 g^0_0 ges^4_4
    f^3_3 e^2_2 ees^2_1 d^1_2 des^1_1 \bar "||"
    \newMeasure
    \break

    % p69 line 3
    \clef alto \key c \major d4^1_2 dis^2_1 e^2_2 f^3_3 fis^4_4 g^0_0 gis^1_1 a^1_2 ais^2_1 b^2_2
    c'^3_3 cis'^4_4 \bar "|" \newMeasure d'^0_0 dis'^1_1 e'^1_2 f'^2_1 fis'^2_2 g'^3_3 gis'^4_4
    a'^0_0 ais'^1_1 b'^1_2 c''^2_1 cis''^3_2 \bar "|"
    \newMeasure
    \break

    % p69 line 4
    \clef alto \key c \major d''4^4_3 des''^3_2 c''^2_1 ces''^1_2 bes'^1_1 a'^0_0 aes'^4_4 g'^3_3
    ges'^2_2 f'^2_1 e'^1_2 ees'^1_1 \bar "|" \newMeasure d'^0_0 des'^4_4 c'^3_3 ces'^2_2 bes^2_1 a^1_2
    aes^1_1 g^0_0 ges^4_4 f^3_3 e^2_2 ees^1_1 \bar "||"
    \newMeasure
    \break

    % p69 line 5
    \clef alto \key c \major \positionMark "II" e4^1_1 f^2_2 fis^2_3 g^3_1 gis^3_2 a^4_3
    ais^1_4 \stringUp "G" b^1_1 \crossIn "G" c'^2_2 cis'^2_3 d'^3_1 dis'^3_2 \bar "|" \newMeasure
    e'^4_3 f'^1_4 fis'^1_1 \crossIn "D" g'^2_2 gis'^2_3 a'^3_1 ais'^3_2 b'^4_3 c''^1_4
    cis''^1_1 \crossIn "A" d''^2_2 dis''^2_3 \bar "|"
    \newMeasure
    \break

    % p69 line 6
    \clef alto \key c \major e''4^3\sd "4" "(3)" ees''^2_3 d''^2_2 des''^1_1 \crossOut c''^1_4
    b'^4_3 bes'^3_2 a'^3_1 aes'^2_3 g'^2_2 ges'^1_1 \crossOut f'^1_4 \bar "|" \newMeasure e'^4_3
    ees'^3_2 d'^3_1 des'^2_3 c'^2_2 b^1_1 \crossOut bes^1_4 a^4_3 aes^3_2 g^3_1 ges^2_3 f^2_2
    \bar "|" \newMeasure \once \override NoteHead.duration-log = #0 e1 \bar "||"
    \newMeasure
    \break
  }
}
