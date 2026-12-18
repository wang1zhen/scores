\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p30: broken thirds in three octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key gis \minor \positionMark "G-Sharp Melodic Minor" gis,4^1 b,^4 ais,^3 cis^2 b,^1
    dis^4 cis^2 e^2_\markup \fontsize #-2 \bold \center-column { "II" } \bar "|"
    dis^1 fisis^4 eis^2 gis^2 fisis ais gis b^2_\markup \fontsize #-2 \bold \center-column { "I" }
    \bar "|"
    ais cis' b dis'^2_3 \clef treble cis'^1_1 e'!^3_4 dis'^2_3 fisis'^2_3 \bar "|"
    eis'^1_1 gis'^3_4 fisis'^2_3 ais'^2 gis' b' ais' cis''^2 \bar "|"
    b' dis'' cis'' e''!^2 dis'' fisis'' eis'' gis''^2 \bar "|"
    \break
    % line 2
    \clef treble \key gis \minor fisis''^1 ais''^3 gis''^2 e''!^2 fis'' dis'' e'' cis''^2 \bar "|"
    dis'' b' cis'' ais'^2 b' gis' ais' fis'^2 \bar "|"
    gis'^4 e' fis' dis'^2_3 e'^3_4 cis'^1_1 dis'^2_3 b^2 \bar "|"
    \clef bass cis'^4 ais^1 b^2 gis^2_\markup \fontsize #-2 \bold \center-column { "II" } ais fis
    gis e^2 \bar "|"
    fis dis e cis^2_\markup \fontsize #-2 \bold \center-column { "III" } dis b, cis ais,^2
    \bar "||"
    \break
    % line 3
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key e \major
    \positionMark "E Major" e,^1_\markup \fontsize #-2 \bold \center-column { "IV" } gis,^4 fis,^2
    a,^\markup \fontsize #-2 \bold \center-column { "III" "2" } gis, b, a, cis^2_\markup \fontsize
    #-2 \bold \center-column { "III" } \bar "|"
    b, dis cis e^\markup \fontsize #-2 \bold \center-column { "II" "2" } dis fis e gis^2_\markup
    \fontsize #-2 \bold \center-column { "3" "II" } \bar "|"
    fis^1_1 a^3_4 gis^2_3 b^2 a^1 cis'^4 b^2 dis'^\markup \fontsize #-2 \bold \center-column { "I"
    "2" }_\markup \fontsize #-2 \bold \center-column { "3" "I" } \bar "|"
    \clef treble cis'^1_1 e'^3_4 dis'^2_3 fis'^2 e' gis' fis' a'^2 \bar "|"
    gis' b' a' cis''^2 b' dis'' cis'' e''^2 \bar "|"
    \break
    % line 4
    \clef treble \key e \major dis''^1 fis''^3 e''^2 cis''^2 dis'' b' cis'' a'^2 \bar "|"
    b' gis' a' fis'^2 gis'^4 e' fis' dis'^2_3 \bar "|"
    e'^3_4 cis'_1 dis'_3 b^2_\markup \fontsize #-2 \bold \center-column { "II" } \clef bass cis'^4
    a b gis^2_3 \bar "|"
    a^3_4 fis_1 gis_3 e^2 fis dis e cis^2_\markup \fontsize #-2 \bold \center-column { "III" }
    \bar "|"
    dis b, cis a,^2 b, gis, a, fis,^2_\markup \fontsize #-2 \bold \center-column { "IV" } \bar "||"
    \break
    % line 5
    \clef bass \key cis \minor \positionMark "C-Sharp Melodic Minor" cis,^1 e,^4 dis,^3 fis,^2 e,
    gis, fis, a,^2_\markup \fontsize #-2 \bold \center-column { "III" } \bar "|"
    gis,^1 bis,^4 ais,^2 cis^2 bis, dis cis e^2_\markup \fontsize #-2 \bold \center-column { "II" }
    \bar "|"
    dis^1 fis^4 e^2 gis^2_3 fis^1_1 a!^3_4 gis_3 bis^\markup \fontsize #-2 \bold \center-column {
    "I" "2" }_3 \bar "|"
    ais^1_1 cis'^3_4 bis_3 dis'^2_\markup \fontsize #-2 \bold \center-column { "3" "I" } \clef
    tenor cis'^1_1 e'^3_4 dis'_3 fis'^2 \bar "|"
    e' gis'^4 fis' a'!^2 gis' bis' ais' cis''^2 \bar "|"
    \break
    % line 6
    \clef tenor \key cis \minor bis'^1 dis''^3 cis''^2 a'!^2 b' gis' a' fis'^2 \bar "|"
    gis' e' fis' dis'^2_3 e'^3_4 cis'^1_1 dis'^2_3 b^2_\markup \fontsize #-2 \bold \center-column {
    "II" } \bar "|"
    \clef bass cis'^4 a b gis^2_3 a^3_4 fis^1_1 gis^2_3 e^2 \bar "|"
    fis dis e cis^2_\markup \fontsize #-2 \bold \center-column { "III" } dis b, cis a,^2 \bar "|"
    b, gis, a, fis,^2_\markup \fontsize #-2 \bold \center-column { "IV" } gis, e, fis, dis,^2
    \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key a \major
    \positionMark "A Major" a,^1 cis^4 b,^2 d^0 cis^4 e^1 d^0 fis^2 \bar "|"
    e gis fis a^0 gis^4 b^1 a^0 cis'^2_3 \bar "|"
    \clef treble b^1_1 d'^3_4 cis'^2_3 e'^2 d'^1 fis'^4 e'^2 gis'^2 \bar "|"
    fis' a' gis' b'^2 a' cis'' b' d''^2 \bar "|"
    cis'' e'' d'' fis''^2 e'' gis'' fis'' a''^2 \bar "|"
    \break
    % line 8
    \clef treble \key a \major gis''^1 b''^3 a''^2 fis''^2 gis'' e'' fis'' d''^2 \bar "|"
    e'' cis'' d'' b'^2 cis'' a' b' gis'^2 \bar "|"
    a' fis' gis' e'^2 fis'^4 d'^1 e'^2 cis'^2_3 \bar "|"
    d'^3_4 b^1_1 cis'^2_3 a^0 \clef bass b^1 gis^4 a^0 fis^2 \bar "|"
    gis e fis d^0 e^1 cis^4 d^0 b,^2 \bar "||"
  }
}
