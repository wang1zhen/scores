\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p79: chromatic scale in one position from B3
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p79 line 5
    \clef treble \key c \major b4^\thumbSign_\thumbSign c'^1_1 cis'^1_2 d'^2_3 dis'^2_1 e'^3_2
    f'^3_3 fis'^\thumbSign_\thumbSign g'^1_1 gis'^1_2 a'^2_3 ais'^2_1 \bar "|" b'^3_2 c''^3_3
    cis''^\thumbSign_\thumbSign d''^1_1 dis''^1_2 e''^2_3 f''^2_1 fis''^3_2 g''^3_3
    gis''^\thumbSign_\thumbSign a''^1_1 ais''^2_2 \bar "|"
    \break

    % p79 line 6
    \clef treble \key c \major b''4^3_3 bes''^2_2 a''^1_1 aes''^\thumbSign_\thumbSign g''^3_3
    ges''^3_2 f''^2_1 e''^2_3 ees''^1_2 d''^1_1 des''^\thumbSign_\thumbSign c''^3_3 \bar "|"
    b'^3_2 bes'^2_1 a'^2_3 aes'^1_2 g'^1_1 ges'^\thumbSign_\thumbSign f'^3_3 e'^3_2 ees'^2_1
    d'^2_3 des'^1_2 c'^\thumbSign_1 \bar "||"
    \break
  }
}
