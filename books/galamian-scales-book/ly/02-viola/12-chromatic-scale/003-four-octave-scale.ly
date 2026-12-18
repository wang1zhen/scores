\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch12-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p67 line 1
    \clef alto \key c \major c4 cis^1_1 d^2_2 dis^1_3 e^2_1 f^3_2 fis^4_3 g^0_0 gis^1_1 a^2_2
    bes^1_3 b^2_1 \bar "|" \newMeasure c'^3_2 cis'^4_3 d'^0_0 dis'^1_1 e'^2_2 f'^1_3 fis'^2_1
    g'^3_2 gis'^4_3 a'^0_0 bes'^1_1 b'^2_2 \bar "|"
    \newMeasure
    \break

    % p67 line 2
    \clef treble \key c \major c''4^1_3 cis''^2_1 d''^3_2 dis''^1_3 e''^2_1 f''^3_2 fis''^1_3
    g''^2_1 gis''^3_2 a''^1_3 bes''^2_1 b''^3_2 \bar "|" \newMeasure c'''^1_3 cis'''^2_1 d'''^1_2
    dis'''^2_3 e'''^1_1 f'''^2_2 fis'''^1_1 g'''^2_2 gis'''^1_1 a'''^2_2 bes'''^2_2 b'''^3_3
    \bar "|"
    \newMeasure
    \break

    % p67 line 3
    \clef treble \key c \major c''''4^3_3 ces''''^3_3 bes'''^2_2 a'''^2_2 aes'''^1_1 g'''^2_2
    ges'''^1_1 f'''^2_2 e'''^1_1 ees'''^3_2 d'''^2_1 des'''^1_2 \bar "|" \newMeasure c'''^3_1
    ces'''^2_3 bes''^1_2 a''^3_1 aes''^2_3 g''^1_2 ges''^3_1 f''^2_3 e''^1_2 ees''^3_1 d''^2_3
    des''^1_2 \bar "|"
    \newMeasure
    \break

    % p67 line 4
    \clef alto \key c \major c''4^3_1 ces''^2_2 bes'^1_1 a'^0_0 aes'^4_3 g'^3_2 ges'^2_1 f'^1_3 e'^2_2
    ees'^1_1 d'^0_0 des'^4_3 \bar "|" \newMeasure c'^3_2 ces'^2_1 bes^1_3 a^2_2 aes^1_1 g^0_0 ges^4_3
    f^3_2 e^2_1 ees^1_3 d^2_2 des^1_1 \bar "|" \newMeasure
    \once \override NoteHead.duration-log = #0 c1 \bar "||"
    \newMeasure
    \break
  }
}
