\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 12, source PDF p78: chromatic scale in one position from D-sharp3
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p78 line 3
    \clef bass \key c \major dis4^\thumbSign_\thumbSign e^1_1 f^1_2 fis^2_3 g^2_1 gis^3_2 a^3_3
    ais^\thumbSign_\thumbSign b^1_1 c'^1_2 cis'^2_3 d'^2_1 \bar "|" \clef treble dis'^3_2
    e'^3_3 f'^\thumbSign_\thumbSign fis'^1_1 g'^1_2 gis'^2_3 a'^2_1 ais'^3_2 b'^3_3
    c''^\thumbSign_\thumbSign cis''^1_1 d''^2_2 \bar "|"
    \break

    % p78 line 4
    \clef treble \key c \major ees''4^3_3 d''^2_2 des''^1_1 c''^\thumbSign_\thumbSign b'^3_3
    bes'^3_2 a'^2_1 aes'^2_3 g'^1_2 ges'^1_1 f'^\thumbSign_\thumbSign e'^3_3 \bar "|"
    \clef bass ees'^3_2 d'^2_1 des'^2_3 c'^1_2 b^1_1 bes^\thumbSign_\thumbSign a^3_3 aes^3_2
    g^2_1 ges^2_3 f^1_2 e^\thumbSign_1 \bar "||"
    \break
  }
}
