\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p12: broken thirds in two octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key des \major \positionMark "D-Flat Major" des,4^1 f,^2_3 ees,^1_1 ges,^3_4 f,^2_3
    aes,^2 ges,^1 bes,^4 \bar "|"
    aes,^2 c^2_\markup \fontsize #-2 \bold \center-column { "3" "III" } bes,^1_1 des^3_4 c^2_3
    ees^2 des^1 f^4 \bar "|"
    ees^2 ges^2_\markup \fontsize #-2 \bold \center-column { "II" } f^1 aes^4 ges^2 bes^2 aes^1
    c'^4 \bar "|"
    bes^2 des'^2_\markup \fontsize #-2 \bold \center-column { "I" } c'^1 ees'^4 des'^2 bes^2 c'^4
    aes^1 \bar "|"
    bes^2 ges^2 aes^4 f^1 ges^2 ees^2 f^4 des^1 \bar "|"
    \break
    % line 2
    \clef bass \key des \major ees^2 c^2_3 des^3_4 bes,^1_1 c^2_3 aes,^2 bes,^4 ges,^1 \bar "|"
    aes,^2 f,^2_3 ges,^3_4 ees,^1_1 f,_3 des,^1 ees, f, \bar "||"
    \positionMark "B-Flat Melodic Minor" bes,^2 des^2 c^1 ees^4 des^2 f^2_\markup \fontsize #-2
    \bold \center-column { "3" "II" } ees^1_1 ges^3_4 \bar "|"
    f^2_3 a^2_3 g^1_1 bes^3_4 a^2_3 c'^2_\markup \fontsize #-2 \bold \center-column { "3" "I" }
    bes^1_1 des'^3_4 \bar "|"
    \clef tenor c'^2_3 ees'^2 des'^1 f'^4 ees'^2 ges'^2 f'^1 a'^3 \bar "|"
    \break
    % line 3
    \clef tenor \key bes \minor g'^2 bes'^2 a'^1 c''^3 bes'^2 ges'^2 aes'^4 f'^1 \bar "|"
    ges'^2 ees'^2 f'^4 des'^1 ees'^2 c'^2_3 des'^3_4 bes^1_1 \bar "|"
    \clef bass c'^2_3 aes^2 bes^4 ges^1 aes^2 f^2_3 ges^3_4 ees^1_1 \bar "|"
    f^2_3 des^2 ees^4 c^1 des bes,^1 ces des \bar "||"
    \break
    % line 4
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key fis \major
    \positionMark "F-Sharp Major" fis,^4_4 ais,^2_\markup \fontsize #-2 \bold \center-column { "3"
    "III" } gis,^1_1 b,^3_4 ais,^2_3 cis^2 b,^1 dis^4 \bar "|"
    cis^2 eis^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } dis^1_1 fis^3_4 eis^2_3
    gis^2 fis^1 ais^4 \bar "|"
    gis^2 b^2_\markup \fontsize #-2 \bold \center-column { "I" } ais^1 cis'^4 \clef tenor b^2
    dis'^2 cis'^1 eis'^4 \bar "|"
    dis'^2 fis'^2 eis'^1 gis'^4 fis'^2 dis'^2 eis'^4 cis'^1 \bar "|"
    dis'^2 b^2 cis'^4 ais^1 \clef bass b^2 gis^2_\markup \fontsize #-2 \bold \center-column { "II"
    } ais^4 fis^1 \bar "|"
    \break
    % line 5
    \clef bass \key fis \major gis^2 eis^2_3 fis^3_4 dis^1_1 eis^2_3 cis^2_\markup \fontsize #-2
    \bold \center-column { "III" } dis^4 b,^1 \bar "|"
    cis^2 ais,^2_3 b,^3_4 gis,^1_1 ais,_3 fis,^1_\markup \fontsize #-2 \bold \center-column { "IV"
    } gis, ais, \bar "||"
    \positionMark "D-Sharp Melodic Minor" dis,^1 fis,^2 eis,^1 gis,^4 fis,^2 ais,^2_\markup
    \fontsize #-2 \bold \center-column { "3" "III" } gis,^1_1 b,^3_4 \bar "|"
    ais,^2_3 cisis^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } bis,^1_1 dis^3_4
    cisis^2_3 eis^2_3 dis^1_1 fis^3_4 \bar "|"
    eis^2_3 gis^2 fis^1 ais^4 gis^2 b^2_\markup \fontsize #-2 \bold \center-column { "I" } ais^1
    cisis'^4 \bar "|"
    \break
    % line 6
    \clef bass \key dis \minor bis^2 dis'^2 cisis'^1 eis'^4 dis'^2 b^2 cis'^4 ais^1 \bar "|"
    b^2 gis^2_\markup \fontsize #-2 \bold \center-column { "II" } ais^4 fis^1 gis^2 eis^2_3 fis^3_4
    dis^1_1 \bar "|"
    eis^2_3 cis^2_\markup \fontsize #-2 \bold \center-column { "III" } dis^4 b,^1 cis^2 ais,^2_3
    b,^3_4 gis,^1_1 \bar "|"
    ais,^2_3 fis,^2_\markup \fontsize #-2 \bold \center-column { "IV" } gis,^4 eis,^1 fis, dis,^1
    e, fis, \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key b \major
    \positionMark "B Major" b,^2_\markup \fontsize #-2 \bold \center-column { "III" } dis^2_3
    cis^1_1 e^3_4 dis^2_3 fis^2_\markup \fontsize #-2 \bold \center-column { "II" } e^1 gis^4
    \bar "|"
    fis^2 ais^2_3 gis^1_1 b^3_4 ais^2_3 cis'^2_\markup \fontsize #-2 \bold \center-column { "I" }
    b^1 dis'^4 \bar "|"
    \clef tenor cis'^2 e'^2 dis'^1 fis'^4 e'^2 gis'^2 fis'^1 ais'^3 \bar "|"
    gis'^2 b'^2 ais'^1 cis''^3 b'^2 gis'^2 ais'^3 fis'^1 \bar "|"
    gis'^2 e'^2 fis'^4 dis'^1 e'^2 cis'^2 dis'^4 b^1 \bar "|"
    \break
    % line 8
    \clef bass \key b \major cis'^2 ais^2_3 b^3_4 gis^1_1 ais^2_3 fis^2 gis^4 e^1 \bar "|"
    fis^2 dis^2_3 e^3_4 cis^1_1 dis_3 b,^1 cis dis \bar "||"
    \positionMark "G-Sharp Melodic Minor" gis,^1 b,^2 ais,^1 cis^4 b,^2 dis^2_3 cis^1_1 e^3_4
    \bar "|"
    dis^2_3 fisis^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } eis^1_1 gis^3_4
    fisis^2_3 ais^2_3 gis^1_1 b^3_4 \bar "|"
    \clef tenor ais^2_3 cis'^2_\markup \fontsize #-2 \bold \center-column { "I" } b^1 dis'^4 cis'^2
    e'^2 dis'^1 fisis'^4 \bar "|"
    \break
    % line 9
    \clef tenor \key gis \minor eis'^2 gis'^2 fisis'^1 ais'^3 gis'^2 e'^2 fis'^4 dis'^1 \bar "|"
    e'^2 cis'^2 dis'^4 b^1 cis'^2 ais^2_3 b^3_4 gis^1_1 \bar "|"
    \clef bass ais^2_3 fis^2 gis^4 e^1 fis^2 dis^2_3 e^3_4 cis^1_1 \bar "|"
    dis^2_3 b,^2 cis^4 ais,^1 b, gis,^1 a, b, \bar "||"
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key e \major
  }
}
