\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p13: broken thirds in two octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key e \major \positionMark "E Major" e,4^1 gis,^2_3 fis,^1_1 a,^3_4 gis,^2_3
    b,^2_\markup \fontsize #-2 \bold \center-column { "III" } a,^1 cis^4 \bar "|"
    b,^2 dis^2_3 cis^1_1 e^3_4 dis^2_3 fis^2_\markup \fontsize #-2 \bold \center-column { "II" }
    e^1 gis^4 \bar "|"
    fis^2 a^2 gis^1 b^4 a^2 cis'^2_\markup \fontsize #-2 \bold \center-column { "I" } b^1 dis'^4
    \bar "|"
    cis'^2 e'^2 dis'^1 fis'^4 e'^2 cis'^2 dis'^4 b^1 \bar "|"
    cis'^2 a^2 b^4 gis^1 a^2 fis^2 gis^4 e^1 \bar "|"
    \break
    % line 2
    \clef bass \key e \major fis^2 dis^2_3 e^3_4 cis^1_1 dis^2_3 b,^2 cis^4 a,^1 \bar "|"
    b,^2 gis,^2_3 a,^3_4 fis,^1_1 gis,_3 e,^1 fis, gis, \bar "||"
    \positionMark "C-Sharp Melodic Minor" cis,^1 e,^2 dis,^1 fis,^4 e,^2 gis,^2_3 fis,^1_1 a,^3_4
    \bar "|"
    gis,^2_3 bis,^2_\markup \fontsize #-2 \bold \center-column { "3" "III" } ais,^1_1 cis^3_4
    bis,^2_3 dis^2_3 cis^1_1 e^3_4 \bar "|"
    dis^2_3 fis^2_\markup \fontsize #-2 \bold \center-column { "II" } e^1 gis^4 fis^2 a^2 gis^1
    bis^4 \bar "|"
    \break
    % line 3
    \clef bass \key cis \minor ais^2 cis'^2_\markup \fontsize #-2 \bold \center-column { "I" }
    bis^1 dis'^4 cis'^2 a^2 b^4 gis^1 \bar "|"
    a^2 fis^2 gis^4 e^1 fis^2 dis^2_3 e^3_4 cis^1_1 \bar "|"
    dis^2_3 b,^2 cis^4 a,^1 b,^2 gis,^2_3 a,^3_4 fis,^1_1 \bar "|"
    gis,^2_3 e,^2 fis,^4 dis,^1 e, cis,^1 d, e, \bar "||"
    \break
    % line 4
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key a \major
    \positionMark "A Major" a,^1 cis^4 b,^2 d^0_2 cis^4_1 e^1_4 d^0_2 fis^2 \bar "|"
    e gis fis a^0_2 gis_1 b_4 a_2 cis'^\markup \fontsize #-2 \bold \center-column { "(2)" "3" }
    \bar "|"
    \clef tenor b^1 d'^2 cis'^1 e'^4 d'^2 fis'^2 e'^1 gis'^4 \bar "|"
    fis'^2 a'^2 gis'^1 b'^3 a'^2 fis'^2 gis'^4 e'^1 \bar "|"
    fis'^2 d'^2 e'^4 cis'^1 d'^2 b^1 cis'^\markup \fontsize #-2 \bold \center-column { "(2)" "3" }
    a^0_2 \bar "|"
    \break
    % line 5
    \clef bass \key a \major b^1_4 gis^4_1 a^0_2 fis^2 gis e fis d^0_2 \bar "|"
    e_4 cis_1 d^0_2 b,^2 cis a, b, cis \bar "||"
    \positionMark "F-Sharp Melodic Minor" fis,^4 a,^2_\markup \fontsize #-2 \bold \center-column {
    "III" } gis,^1 b,^4 a,^2 cis^2_3 b,^1_1 d^3_4 \bar "|"
    cis^2_3 eis^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } dis^1_1 fis^3_4 eis^2_3
    gis^2_3 fis^1_1 a^3_4 \bar "|"
    gis^2_3 b^2 a^1 cis'^4 \clef tenor b^2 d'^2_\markup \fontsize #-2 \bold \center-column { "I" }
    cis'^1 eis'^4 \bar "|"
    \break
    % line 6
    \clef tenor \key fis \minor dis'^2 fis'^2 eis'^1 gis'^4 fis'^2 d'^2 e'^4 cis'^1 \bar "|"
    d'^2 b^2_\markup \fontsize #-2 \bold \center-column { "II" } cis'^4 a^1 \clef bass b^2 gis^2_3
    a^3_4 fis^1_1 \bar "|"
    gis^2_3 e^2_\markup \fontsize #-2 \bold \center-column { "III" } fis^4 d^1 e^2 cis^2_\markup
    \fontsize #-2 \bold \center-column { "3" "III" } d^3_4 b,^1_1 \bar "|"
    cis^2_3 a,^2 b,^4 gis,^1 a, fis,^1_\markup \fontsize #-2 \bold \center-column { "IV" } g,^2
    a,^4 \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key d \major
    \positionMark "D Major" d,^1 fis,^4 e,^2 g,^0_2 fis,^4_1 a,^1_4 g,^0_2 b,^2 \bar "|"
    a,^1 cis^4 b,^2 d^0_2 cis_1 e_4 d^0_2 fis^3 \bar "|"
    e g fis a^0_2 g_1 b_4 a^0_2 cis'^3 \bar "|"
    b d'^2 cis'^1 e'^4 d'^\markup \fontsize #-2 \bold \center-column { "(4)" "2" } b^1 cis'^3 a^0_2
    \bar "|"
    b_4 g_1 a^0_2 fis^3 g e fis d^0_2 \bar "|"
    \break
    % line 8
    \clef bass \key d \major e^1_4 cis^4_1 d^0_2 b,^2 cis a, b, g,^0_2 \bar "|"
    a,_4 fis,_1 g,^0_2 e,^2 fis, d, e, fis, \bar "||"
    \positionMark "B Melodic Minor" b,^2 d^0_2 cis^4_1 e^1_4 d^0_2 fis^3 e^1 g^4 \bar "|"
    fis^3 ais^3 gis^1 b^4 ais^3 cis'^3 b^1 d'^4 \bar "|"
    \clef tenor cis'^3 e'^2 d'^1 fis'^4 e'^2 g'^2 fis'^1 ais'^3 \bar "|"
    \break
    % line 9
    \clef tenor \key b \minor gis'^2 b'^2 ais'^1 cis''^3 b'^2 g'^2 a'^3 fis'^1 \bar "|"
    g'^2 e'^2 fis'^4 d'^1 e'^2 cis'^3 d'^4 b^1 \bar "|"
    \clef bass cis'^3 a^0_2 b^1_4 g^4_1 a^0_2 fis^3 g^4 e^1 \bar "|"
    fis^3 d^0 e^1 cis^4_3 d^0_4 b,^2_1 c^3_2 d^0_4 \bar "||"
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key g \major
  }
}
