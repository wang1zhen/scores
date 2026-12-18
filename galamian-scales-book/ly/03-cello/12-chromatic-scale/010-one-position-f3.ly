\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p78: chromatic scale in one position from F3
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p78 line 5
    \clef bass \key c \major f4^\thumbSign_\thumbSign fis^1_1 g^1_2 gis^2_3 a^2_1 ais^3_2 b^3_3
    c'^\thumbSign_\thumbSign cis'^1_1 d'^1_2 dis'^2_3 e'^2_1 \bar "|" \clef treble f'^3_2
    fis'^3_3 g'^\thumbSign_\thumbSign gis'^1_1 a'^1_2 ais'^2_3 b'^2_1 c''^3_2 cis''^3_3
    d''^\thumbSign_\thumbSign dis''^1_1 e''^2_2 \bar "|"
    \break

    % p78 line 6
    \clef treble \key c \major f''4^3_3 e''^2_2 ees''^1_1 d''^\thumbSign_\thumbSign des''^3_3
    c''^3_2 b'^2_1 bes'^2_3 a'^1_2 aes'^1_1 g'^\thumbSign_\thumbSign ges'^3_3 \bar "|"
    \clef bass f'^3_2 e'^2_1 ees'^2_3 d'^1_2 des'^1_1 c'^\thumbSign_\thumbSign b^3_3 bes^3_2
    a^2_1 aes^2_3 g^1_2 fis^\thumbSign_1 \bar "||"
    \break
  }
}
