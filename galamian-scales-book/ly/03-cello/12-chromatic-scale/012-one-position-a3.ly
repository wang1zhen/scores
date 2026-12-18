\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p79: chromatic scale in one position from A3
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p79 line 3
    \clef treble \key c \major a4^\thumbSign_\thumbSign ais^1_1 b^1_2 c'^2_3 cis'^2_1 d'^3_2
    dis'^3_3 e'^\thumbSign_\thumbSign f'^1_1 fis'^1_2 g'^2_3 gis'^2_1 \bar "|" a'^3_2 ais'^3_3
    b'^\thumbSign_\thumbSign c''^1_1 cis''^1_2 d''^2_3 dis''^2_1 e''^3_2 f''^3_3
    fis''^\thumbSign_\thumbSign g''^1_1 gis''^2_2 \bar "|"
    \break

    % p79 line 4
    \clef treble \key c \major a''4^3_3 aes''^2_2 g''^1_1 ges''^\thumbSign_\thumbSign f''^3_3
    e''^3_2 ees''^2_1 d''^2_3 des''^1_2 c''^1_1 b'^\thumbSign_\thumbSign bes'^3_3 \bar "|"
    a'^3_2 aes'^2_1 g'^2_3 ges'^1_2 f'^1_1 e'^\thumbSign_\thumbSign ees'^3_3 d'^3_2 des'^2_1
    c'^2_3 b^1_2 ais^\thumbSign_1 \bar "||"
    \break
  }
}
