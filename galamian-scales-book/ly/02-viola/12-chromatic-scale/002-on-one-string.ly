\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch12-vn-va.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p85 line 1
    \clef alto \key c \major \positionMark "C" c4 cis^1_1 d^1_2 dis^2_1 e^1_2 f^2_3 fis^1_1 g^2_2
    gis^1_3 a^2_1 bes^1_2 b^2_3 \bar "|" \newMeasure c'^1_1 cis'^2_2 d'^1_3 dis'^2_1 e'^1_2 f'^2_3
    fis'^1_2 g'^2_3 gis'^1_2 a'^2_3 bes'^2_2 b'^3_3 \bar "|"
    \newMeasure
    \break

    % p85 line 2
    \clef alto \key c \major c''4^3_3 ces''^3_3 bes'^2_2 a'^2_3 aes'^1_2 g'^2_1 ges'^1_3 f'^2_2 e'^1_1
    ees'^2_3 d'^1_2 des'^2_1 \bar "|" \newMeasure c'^1_3 ces'^3_2 bes^2_1 a^1_3 aes^3_2 g^2_1 ges^1_3
    f^3_2 e^2_1 ees^1_3 d^2_2 des^1_1 \bar "|" \newMeasure
    \once \override NoteHead.duration-log = #0 c1 \bar "||"
    \newMeasure
    \break

    % p85 line 3
    \clef alto \key c \major \positionMark "A" a'4^0 bes'^1_1 b'^1_2
    c''^2_1 cis''^1_2 d''^2_1 dis''^2_2 e''^3_1 f''^1_2 fis''^2_1
    g''^2_2 gis''^3_1 \bar "|" \newMeasure \clef treble a''^1_2 bes''^2_3 b''^2_2 c'''^3_3
    cis'''^1_2 d'''^2_3 dis'''^2_2 e'''^3_3 f'''^1_2 fis'''^2_3 g'''^2_2 gis'''^3_3 \bar "|"
    \newMeasure
    \break

    % p85 line 4
    \clef treble \key c \major a'''4^3_3 aes'''^3_3 g'''^2_2 ges'''^2_3 f'''^1_2 e'''^3_3
    ees'''^2_2 d'''^1_3 des'''^4_2 c'''^3_3 ces'''^2_2 bes''^1_3 \bar "|" \newMeasure a''^4_2
    aes''^3_1 g''^2_3 ges''^1_2 f''^4_1 e''^3_3 \clef alto ees''^2_2 d''^1_1 des''^4_3 c''^3_2
    ces''^2_1 bes'^1_1 \bar "|" \newMeasure \once \override NoteHead.duration-log = #0 a'1 \bar "||"
    \newMeasure
    \break
  }
}
