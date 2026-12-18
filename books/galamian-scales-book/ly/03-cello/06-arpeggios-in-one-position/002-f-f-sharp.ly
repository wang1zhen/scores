\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p83: bars 13-28
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 7
    \clef bass \key f \major
    f,4^1 a,!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } des^2 f^\thumbSign a!^3_2 des'^1_1
    f'^4_3 des'^1_1 a^3_2 f^\thumbSign des^2 a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    f,4^1 a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } d^2 f^\thumbSign a^2 d'^1
    f'^3 d'^1 a^2 f^\thumbSign d^2 a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    \break
    % line 8
    \clef bass \key f \major
    f,4^1 a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ees^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } f^\thumbSign a^3_2 ees'^2_1
    f'^4_3 ees'^2_1 a^3_2 f^\thumbSign ees^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    f,4^1 bes,^\thumbSign d^2 f^\thumbSign bes^3 d'^1
    f'^3 d'^1 bes^3 f^\thumbSign d^2 bes,^\thumbSign
    \bar "|"
    \break
    % line 9
    \clef bass \key f \major
    f,4^1 bes,^\thumbSign des^2 f^\thumbSign bes^3_4 des'^1_1
    f'^3_4 des'^1_1 bes^3_4 f^\thumbSign des^2 bes,^\thumbSign
    \bar "|"
    f,4^1 bes,^\thumbSign c^1 f^\thumbSign bes^3 c'^\thumbSign
    f'^3 c'^\thumbSign bes^3 f^\thumbSign c^1 bes,^\thumbSign
    \bar "|"
    \break
    % line 10
    \clef bass \key f \major
    f,4^1 a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } c^1 f^\thumbSign a^2 c'^\thumbSign
    f'^3 c'^\thumbSign a^2 f^\thumbSign c^1 a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "||"
    \key fis \major
    fis,4^1 ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } cis^1 fis^\thumbSign ais^2 cis'^\thumbSign
    fis'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } cis'^\thumbSign ais^2 fis^\thumbSign cis^1 ais,^3
    \bar "|"
    \break
    % line 11
    \clef bass \key fis \major
    fis,4^1 a,^3 cis^1 fis^\thumbSign a^2 cis'^\thumbSign
    fis'^3 cis'^\thumbSign a^2 fis^\thumbSign cis^1 a,^3
    \bar "|"
    fis,4^1 a,^3 d^2 fis^\thumbSign a^2 d'^1
    fis'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } d'^1 a^2 fis^\thumbSign d^2 a,^3
    \bar "|"
    \break
    % line 12
    \clef bass \key fis \major
    fis,4^1 ais,!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } d^2 fis^\thumbSign ais!^3_2 d'^1_1
    fis'^4_3 d'^1_1 ais^3_2 fis^\thumbSign d^2 ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    fis,4^1 ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } dis^2 fis^\thumbSign ais^2 dis'^1
    fis'^3 dis'^1 ais^2 fis^\thumbSign dis^2 ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    \break
    % line 13
    \clef bass \key fis \major
    fis,4^1 ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } e^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } fis^\thumbSign ais^3_2 e'^2_1
    fis'^4_3 e'^2_1 ais^3_2 fis^\thumbSign e^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    fis,4^1 b,^\thumbSign dis^2 fis^\thumbSign b^3 dis'^1
    fis'^3 dis'^1 b^3 fis^\thumbSign dis^2 b,^\thumbSign
    \bar "|"
    \break
    % line 14
    \clef bass \key fis \major
    fis,4^1 b,^\thumbSign d^2 fis^\thumbSign b^3_4 d'^1_1
    fis'^3_4 d'^1_1 b^3_4 fis^\thumbSign d^2 b,^\thumbSign
    \bar "|"
    fis,4^1 b,^\thumbSign cis^1 fis^\thumbSign b^3 cis'^\thumbSign
    fis'^3 cis'^\thumbSign b^3 fis^\thumbSign cis^1 b,^\thumbSign
    \bar "|"
  }
}
