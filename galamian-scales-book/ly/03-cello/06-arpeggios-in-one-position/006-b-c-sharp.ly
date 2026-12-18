\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p87: bars 77-92
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 39
    \clef tenor \key b \major
    b,4^1 e^\thumbSign g^2 b^\thumbSign e'^3_4 g'^1_1
    b'^3_4 g'^1_1 e'^3_4 b^\thumbSign g^2 e^\thumbSign
    \bar "|"
    b,4^1 e^\thumbSign fis^1 b^\thumbSign e'^3 fis'^\thumbSign
    b'^3 fis'^\thumbSign e'^3 b^\thumbSign fis^1 e^\thumbSign
    \bar "|"
    \break
    % line 40
    \clef tenor \key b \major
    b,4^1 dis^3 fis^1 b^\thumbSign dis'^2 fis'^\thumbSign
    b'^3 fis'^\thumbSign dis'^2 b^\thumbSign fis^1 dis^3
    \bar "||"
    \set Staff.printKeyCancellation = ##t \key c \major
    \set Staff.printKeyCancellation = ##f
    c4^1 e^3 g^1 c'^\thumbSign e'^2 g'^\thumbSign
    c''^3 g'^\thumbSign e'^2 c'^\thumbSign g^1 e^3
    \bar "|"
    \break
    % line 41
    \clef tenor \key c \major
    c4^1 ees^3 g^1 c'^\thumbSign ees'^2 g'^\thumbSign
    c''^3 g'^\thumbSign ees'^2 c'^\thumbSign g^1 ees^3
    \bar "|"
    c4^1 ees^3 aes^2 c'^\thumbSign ees'^2 aes'^1
    c''^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } aes'^1 ees'^2 c'^\thumbSign aes^2 ees^3
    \bar "|"
    \break
    % line 42
    \clef tenor \key c \major
    c4^1 e!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } aes^2 c'^\thumbSign e'!^3_2 aes'^1_1
    c''^4_3 aes'^1_1 e'^3_2 c'^\thumbSign aes^2 e^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    c4^1 e^3 a!^2 c'^\thumbSign e'^2 a'!^1
    c''^3 a'^1 e'^2 c'^\thumbSign a^2 e^3
    \bar "|"
    \break
    % line 43
    \clef tenor \key c \major
    c4^1 e^3 bes^2 c'^\thumbSign e'^3_2 bes'^2_1
    c''^4_3 bes'^2_1 e'^3_2 c'^\thumbSign bes^2 e^3
    \bar "|"
    c4^1 f^\thumbSign a^2 c'^\thumbSign f'^3 a'^1
    c''^3 a'^1 f'^3 c'^\thumbSign a^2 f^\thumbSign
    \bar "|"
    \break
    % line 44
    \clef tenor \key c \major
    c4^1 f^\thumbSign aes^2 c'^\thumbSign f'^3_4 aes'^1_1
    c''^3_4 aes'^1_1 f'^3_4 c'^\thumbSign aes^2 f^\thumbSign
    \bar "|"
    c4^1 f^\thumbSign g^1 c'^\thumbSign f'^3 g'^\thumbSign
    c''^3 g'^\thumbSign f'^3 c'^\thumbSign g^1 f^\thumbSign
    \bar "|"
    \break
    % line 45
    \clef tenor \key c \major
    c4^1 e^3 g^1 c'^\thumbSign e'^2 g'^\thumbSign
    c''^3 g'^\thumbSign e'^2 c'^\thumbSign g^1 e^3
    \bar "||"
    \key cis \major
    cis4^1 eis^3 gis^1 cis'^\thumbSign eis'^2 gis'^\thumbSign
    cis''^3 gis'^\thumbSign eis'^2 cis'^\thumbSign gis^1 eis^3
    \bar "|"
    \break
    % line 46
    \clef tenor \key cis \major
    cis4^1 e^3 gis^1 cis'^\thumbSign e'^2 gis'^\thumbSign
    cis''^3 gis'^\thumbSign e'^2 cis'^\thumbSign gis^1 e^3
    \bar "|"
    cis4^1 e^3 a^2 cis'^\thumbSign e'^2 a'^1
    cis''^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } a'^1 e'^2 cis'^\thumbSign a^2 e^3
    \bar "|"
  }
}
