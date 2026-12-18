\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p79: chromatic scale in one position from G3
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p79 line 1
    \clef bass \key c \major g4^\thumbSign_\thumbSign gis^1_1 a^1_2 ais^2_3 b^2_1 c'^3_2
    cis'^3_3 d'^\thumbSign_\thumbSign dis'^1_1 e'^1_2 f'^2_3 fis'^2_1 \bar "|" \clef treble
    g'^3_2 gis'^3_3 a'^\thumbSign_\thumbSign ais'^1_1 b'^1_2 c''^2_3 cis''^2_1 d''^3_2
    dis''^3_3 e''^\thumbSign_\thumbSign f''^1_1 fis''^2_2 \bar "|"
    \break

    % p79 line 2
    \clef treble \key c \major g''4^3_3 ges''^2_2 f''^1_1 e''^\thumbSign_\thumbSign ees''^3_3
    d''^3_2 des''^2_1 c''^2_3 b'^1_2 bes'^1_1 a'^\thumbSign_\thumbSign aes'^3_3 \bar "|"
    \clef bass g'^3_2 ges'^2_1 f'^2_3 e'^1_2 ees'^1_1 d'^\thumbSign_\thumbSign des'^3_3 c'^3_2
    b^2_1 bes^2_3 a^1_2 gis^\thumbSign_1 \bar "||"
    \break
  }
}
