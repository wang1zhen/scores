\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p86: bars 61-76
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 31
    \clef bass \key bes \major
    bes,4^1 des^3 f^1 \clef tenor bes^\thumbSign des'^2 f'^\thumbSign
    bes'^3 f'^\thumbSign des'^2 bes^\thumbSign f^1 des^3
    \bar "|"
    bes,4^1 des^3 ges^2 bes^\thumbSign des'^2 ges'^1
    bes'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ges'^1 des'^2 bes^\thumbSign ges^2 des^3
    \bar "|"
    \break
    % line 32
    \clef tenor \key bes \major
    bes,4^1 d!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ges^2 bes^\thumbSign d'!^3_2 ges'^1_1
    bes'^4_3 ges'^1_1 d'^3_2 bes^\thumbSign ges^2 d^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    bes,4^1 d^3 g!^2 bes^\thumbSign d'^2 g'!^1
    bes'^3 g'^1 d'^2 bes^\thumbSign g^2 d^3
    \bar "|"
    \break
    % line 33
    \clef tenor \key bes \major
    bes,4^1 d^3 aes^2 bes^\thumbSign d'^3_2 aes'^2_1
    bes'^4_3 aes'^2_1 d'^3_2 bes^\thumbSign aes^2 d^3
    \bar "|"
    bes,4^1 ees^\thumbSign g^2 bes^\thumbSign ees'^3 g'^1
    bes'^3 g'^1 ees'^3 bes^\thumbSign g^2 ees^\thumbSign
    \bar "|"
    \break
    % line 34
    \clef tenor \key bes \major
    bes,4^1 ees^\thumbSign ges^2 bes^\thumbSign ees'^3_4 ges'^1_1
    bes'^3_4 ges'^1_1 ees'^3_4 bes^\thumbSign ges^2 ees^\thumbSign
    \bar "|"
    bes,4^1 ees^\thumbSign f^1 bes^\thumbSign ees'^3 f'^\thumbSign
    bes'^3 f'^\thumbSign ees'^3 bes^\thumbSign f^1 ees^\thumbSign
    \bar "|"
    \break
    % line 35
    \clef tenor \key bes \major
    bes,4^1 d^3 f^1 bes^\thumbSign d'^2 f'^\thumbSign
    bes'^3 f'^\thumbSign d'^2 bes^\thumbSign f^1 d^3
    \bar "||"
    \key b \major
    b,4^1 dis^3 fis^1 b^\thumbSign dis'^2 fis'^\thumbSign
    b'^3 fis'^\thumbSign dis'^2 b^\thumbSign fis^1 dis^3
    \bar "|"
    \break
    % line 36
    \clef tenor \key b \major
    b,4^1 d^3 fis^1 b^\thumbSign d'^2 fis'^\thumbSign
    b'^3 fis'^\thumbSign d'^2 b^\thumbSign fis^1 d^3
    \bar "|"
    b,4^1 d^3 g^2 b^\thumbSign d'^2 g'^1
    b'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } g'^1 d'^2 b^\thumbSign g^2 d^3
    \bar "|"
    \break
    % line 37
    \clef tenor \key b \major
    b,4^1 dis!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } g^2 b^\thumbSign dis'!^3_2 g'^1_1
    b'^4_3 g'^1_1 dis'^3_2 b^\thumbSign g^2 dis^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    b,4^1 dis^3 gis!^2 b^\thumbSign dis'^2 gis'!^1
    b'^3 gis'^1 dis'^2 b^\thumbSign gis^2 dis^3
    \bar "|"
    \break
    % line 38
    \clef tenor \key b \major
    b,4^1 dis^3 a^2 b^\thumbSign dis'^3_2 a'^2_1
    b'^4_3 a'^2_1 dis'^3_2 b^\thumbSign a^2 dis^3
    \bar "|"
    b,4^1 e^\thumbSign gis^2 b^\thumbSign e'^3 gis'^1
    b'^3 gis'^1 e'^3 b^\thumbSign gis^2 e^\thumbSign
    \bar "|"
  }
}
