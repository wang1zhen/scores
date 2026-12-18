\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p88: bars 93-108
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 47
    \clef tenor \key cis \major
    cis4^1 eis!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } a^2 cis'^\thumbSign eis'!^3_2 a'^1_1
    cis''^4_3 a'^1_1 eis'^3_2 cis'^\thumbSign a^2 eis^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    cis4^1 eis^3 ais!^2 cis'^\thumbSign eis'^2 ais'!^1
    cis''^3 ais'^1 eis'^2 cis'^\thumbSign ais^2 eis^3
    \bar "|"
    \break
    % line 48
    \clef tenor \key cis \major
    cis4^1 eis^3 b^2 cis'^\thumbSign eis'^3_2 b'^2_1
    cis''^4_3 b'^2_1 eis'^3_2 cis'^\thumbSign b^2 eis^3
    \bar "|"
    cis4^1 fis^\thumbSign ais^2 cis'^\thumbSign fis'^3 ais'^1
    cis''^3 ais'^1 fis'^3 cis'^\thumbSign ais^2 fis^\thumbSign
    \bar "|"
    \break
    % line 49
    \clef tenor \key cis \major
    cis4^1 fis^\thumbSign a^2 cis'^\thumbSign fis'^3_4 a'^1_1
    cis''^3_4 a'^1_1 fis'^3_4 cis'^\thumbSign a^2 fis^\thumbSign
    \bar "|"
    cis4^1 fis^\thumbSign gis^1 cis'^\thumbSign fis'^3 gis'^\thumbSign
    cis''^3 gis'^\thumbSign fis'^3 cis'^\thumbSign gis^1 fis^\thumbSign
    \bar "|"
    \break
    % line 50
    \clef tenor \key cis \major
    cis4^1 eis^3 gis^1 cis'^\thumbSign eis'^2 gis'^\thumbSign
    cis''^3 gis'^\thumbSign eis'^2 cis'^\thumbSign gis^1 eis^3
    \bar "||"
    \key d \major
    d4^1 fis^3 a^1 d'^\thumbSign fis'^2 a'^\thumbSign
    d''^3 a'^\thumbSign fis'^2 d'^\thumbSign a^1 fis^3
    \bar "|"
    \break
    % line 51
    \clef tenor \key d \major
    d4^1 f^3 a^1 d'^\thumbSign f'^2 a'^\thumbSign
    d''^3 a'^\thumbSign f'^2 d'^\thumbSign a^1 f^3
    \bar "|"
    d4^1 f^3 bes^2 d'^\thumbSign f'^2 bes'^1
    d''^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } bes'^1 f'^2 d'^\thumbSign bes^2 f^3
    \bar "|"
    \break
    % line 52
    \clef tenor \key d \major
    d4^1 fis!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } bes^2 d'^\thumbSign fis'!^3_2 bes'^1_1
    d''^4_3 bes'^1_1 fis'^3_2 d'^\thumbSign bes^2 fis^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    d4^1 fis^3 b!^2 d'^\thumbSign fis'^2 b'!^1
    d''^3 b'^1 fis'^2 d'^\thumbSign b^2 fis^3
    \bar "|"
    \break
    % line 53
    \clef tenor \key d \major
    d4^1 fis^3 c'^2 d'^\thumbSign fis'^3_2 c''^2_1
    d''^4_3 c''^2_1 fis'^3_2 d'^\thumbSign c'^2 fis^3
    \bar "|"
    d4^1 g^\thumbSign b^2 d'^\thumbSign g'^3 b'^1
    d''^3 b'^1 g'^3 d'^\thumbSign b^2 g^\thumbSign
    \bar "|"
    \break
    % line 54
    \clef tenor \key d \major
    d4^1 g^\thumbSign bes^2 d'^\thumbSign g'^3_4 bes'^1_1
    d''^3_4 bes'^1_1 g'^3_4 d'^\thumbSign bes^2 g^\thumbSign
    \bar "|"
    d4^1 g^\thumbSign a^1 d'^\thumbSign g'^3 a'^\thumbSign
    d''^3 a'^\thumbSign g'^3 d'^\thumbSign a^1 g^\thumbSign
    \bar "|"
  }
}
