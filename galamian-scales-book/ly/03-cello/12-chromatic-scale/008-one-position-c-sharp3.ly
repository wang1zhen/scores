\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p78: chromatic scale in one position from C-sharp3
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p78 line 1
    \clef bass \key c \major cis4^\thumbSign_\thumbSign d^1_1 dis^1_2 e^2_3 f^2_1 fis^3_2 g^3_3
    gis^\thumbSign_\thumbSign a^1_1 ais^1_2 b^2_3 c'^2_1 \bar "|" \clef treble cis'^3_2 d'^3_3
    dis'^\thumbSign_\thumbSign e'^1_1 f'^1_2 fis'^2_3 g'^2_1 gis'^3_2 a'^3_3
    ais'^\thumbSign_\thumbSign b'^1_1 c''^2_2 \bar "|"
    \break

    % p78 line 2
    \clef treble \key c \major des''4^3_3 c''^2_2 b'^1_1 bes'^\thumbSign_\thumbSign a'^3_3
    aes'^3_2 g'^2_1 ges'^2_3 f'^1_2 e'^1_1 ees'^\thumbSign_\thumbSign d'^3_3 \bar "|"
    \clef bass des'^3_2 c'^2_1 b^2_3 bes^1_2 a^1_1 aes^\thumbSign_\thumbSign g^3_3 ges^3_2
    f^2_1 e^2_3 ees^1_2 d^\thumbSign_1 \bar "||"
    \break
  }
}
