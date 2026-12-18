\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p82: bars 1-12
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key e \major
    e,4^1 g,^3 b,^1 e^\thumbSign g^2 b^\thumbSign
    e'^3 b^\thumbSign g^2 e^\thumbSign b,^1 g,^3
    \bar "|"
    e,4^1 g,^3 c^2 e^\thumbSign g^2 c'^1
    e'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } c'^1 g^2 e^\thumbSign c^2 g,^3
    \bar "|"
    \break
    % line 2
    \clef bass \key e \major
    e,4^1 gis,!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } c^2 e^\thumbSign gis!^3_2 c'^1_1
    e'^4_3 c'^1_1 gis^3_2 e^\thumbSign c^2 gis,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    e,4^1 gis,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } cis^2 e^\thumbSign gis^2 cis'^1
    e'^3 cis'^1 gis^2 e^\thumbSign cis^2 gis,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    \break
    % line 3
    \clef bass \key e \major
    e,4^1 gis,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } d^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } e^\thumbSign gis^3_2 d'^2_1
    e'^4_3 d'^2_1 gis^3_2 e^\thumbSign d^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } gis,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    e,4^1 a,^\thumbSign cis^2 e^\thumbSign a^3 cis'^1
    e'^3 cis'^1 a^3 e^\thumbSign cis^2 a,^\thumbSign
    \bar "|"
    \break
    % line 4
    \clef bass \key e \major
    e,4^1 a,^\thumbSign c^2 e^\thumbSign a^3_4 c'^1_1
    e'^3_4 c'^1_1 a^3_4 e^\thumbSign c^2 a,^\thumbSign
    \bar "|"
    e,4^1 a,^\thumbSign b,^1 e^\thumbSign a^3 b^\thumbSign
    e'^3 b^\thumbSign a^3 e^\thumbSign b,^1 a,^\thumbSign
    \bar "|"
    \break
    % line 5
    \clef bass \key e \major
    e,4^1 gis,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } b,^1 e^\thumbSign gis^2 b^\thumbSign
    e'^3 b^\thumbSign gis^2 e^\thumbSign b,^1 gis,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "||"
    \key f \major
    f,4^1 a,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } c^1 f^\thumbSign a^2 c'^\thumbSign
    f'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } c'^\thumbSign a^2 f^\thumbSign c^1 a,^3
    \bar "|"
    \break
    % line 6
    \clef bass \key f \major
    f,4^1 aes,^3 c^1 f^\thumbSign aes^2 c'^\thumbSign
    f'^3 c'^\thumbSign aes^2 f^\thumbSign c^1 aes,^3
    \bar "|"
    f,4^1 aes,^3 des^2 f^\thumbSign aes^2 des'^1
    f'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } des'^1 aes^2 f^\thumbSign des^2 aes,^3
    \bar "|"
  }
}
