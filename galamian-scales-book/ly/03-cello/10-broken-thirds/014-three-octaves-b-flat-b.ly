\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p29: broken thirds in three octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key bes \minor \positionMark "B-Flat Melodic Minor" bes,4^1 des^4 c^3 ees^2 des^1
    f^4 ees^2 ges^2_\markup \fontsize #-2 \bold \center-column { "II" } \bar "|"
    f^1 a^4 g^2 bes^2 a^1 c'^4 bes^2 des'^2_\markup \fontsize #-2 \bold \center-column { "I" }
    \bar "|"
    \clef treble c'^1 ees'^4 des'^2 f'^2_3 ees'^1_1 ges'^3_4 f'^2_3 a'^2 \bar "|"
    g' bes' a' c''^2 bes' des'' c'' ees''^2 \bar "|"
    des'' f'' ees'' ges''^2 f'' a'' g'' bes''^2 \bar "|"
    \break
    % line 2
    \clef treble \key bes \minor a''^1 c'''^3 bes''^2 ges''!^2 aes'' f'' ges'' ees''^2 \bar "|"
    f'' des'' ees'' c''^2 des'' bes' c'' aes'^2 \bar "|"
    bes' ges' aes' f'^2_3 ges'^3_4 ees'^1_1 f'^2_3 des'^2 \bar "|"
    ees'^4 c'^1 des'^2 bes^2_\markup \fontsize #-2 \bold \center-column { "II" } \clef bass c'^4
    aes^1 bes^2 ges^2 \bar "|"
    aes f ges ees^2_\markup \fontsize #-2 \bold \center-column { "III" } f des ees c^2_3 \bar "||"
    \break
    % line 3
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key fis \major
    \positionMark "F-Sharp Major" fis,^1 ais,^4 gis,^2 b,^2_\markup \fontsize #-2 \bold
    \center-column { "III" } ais, cis b, dis^2 \bar "|"
    cis eis dis fis^2_\markup \fontsize #-2 \bold \center-column { "II" } eis gis fis ais^2_3
    \bar "|"
    gis^1_1 b^3_4 ais^2_3 cis'^2_\markup \fontsize #-2 \bold \center-column { "I" } \clef treble
    b^1 dis'^4 cis'^2 eis'^2_3 \bar "|"
    dis'^1_1 fis'^3_4 eis'_3 gis'^2 fis' ais' gis' b'^2 \bar "|"
    ais' cis'' b' dis''^2 cis'' eis'' dis'' fis''^2 \bar "|"
    \break
    % line 4
    \clef treble \key fis \major eis''^1 gis''^3 fis''^2 dis''^2 eis'' cis'' dis'' b'^2 \bar "|"
    cis'' ais' b' gis'^2 ais' fis' gis' eis'^2_3 \bar "|"
    fis'^3_4 dis'^1_1 eis'^2_3 cis'^2 dis' b cis' ais^2_\markup \fontsize #-2 \bold \center-column
    { "3" "II" } \bar "|"
    \clef bass b^3_4 gis^1_1 ais^2_3 fis^2 gis eis fis dis^2_\markup \fontsize #-2 \bold
    \center-column { "III" } \bar "|"
    eis cis dis b,^2 cis ais,^1 b,^2 gis, \bar "||"
    \break
    % line 5
    \clef bass \key dis \minor \positionMark "D-Sharp Melodic Minor" dis,^1 fis,^4 eis,^3 gis,^2
    fis,^1 ais,^4 gis,^2 b,^2_\markup \fontsize #-2 \bold \center-column { "III" } \bar "|"
    ais,^1 cisis^4 bis,^2 dis^2 cisis^1 eis^4 dis^2 fis^2_\markup \fontsize #-2 \bold
    \center-column { "II" } \bar "|"
    eis gis fis ais^2_3 gis^1_1 b!^3_4 ais^2_3 cisis'^2_\markup \fontsize #-2 \bold \center-column
    { "3" "I" } \bar "|"
    \clef treble bis^1_1 dis'^3_4 cisis'^2_3 eis'^2_3 dis'^1_1 fis'^3_4 eis'^2_3 gis'^2 \bar "|"
    fis' ais' gis' b'!^2 ais' cisis'' bis' dis''^2 \bar "|"
    \break
    % line 6
    \clef treble \key dis \minor cisis''^1 eis''^3 dis''^2 b'!^2 cis'' ais' b' gis'^2 \bar "|"
    ais' fis' gis' eis'^2_3 fis'^3_4 dis'^1_1 eis'^2_3 cis'^2 \bar "|"
    \clef bass dis'^4 b^1 cis'^2 ais^2_\markup \fontsize #-2 \bold \center-column { "3" "II" }
    b^3_4 gis^1_1 ais^2_3 fis^2 \bar "|"
    gis eis fis dis^2_\markup \fontsize #-2 \bold \center-column { "III" } eis cis dis b,^2
    \bar "|"
    cis ais, b, gis,^2_\markup \fontsize #-2 \bold \center-column { "IV" } ais, fis, gis, eis,^2
    \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key b \major
    \positionMark "B Major" b,^1_\markup \fontsize #-2 \bold \center-column { "III" } dis^4 cis^2
    e^\markup \fontsize #-2 \bold \center-column { "II" "2" } dis^1 fis^4 e^2 gis^2_\markup
    \fontsize #-2 \bold \center-column { "II" } \bar "|"
    fis ais gis b^\markup \fontsize #-2 \bold \center-column { "I" "2" } ais cis' b dis'^2_\markup
    \fontsize #-2 \bold \center-column { "3" "I" } \bar "|"
    \clef treble cis'^1_1 e'^3_4 dis'^2_3 fis'^2 e'^1 gis'^4 fis'^2 ais'^2 \bar "|"
    gis' b' ais' cis''^2 b' dis'' cis'' e''^2 \bar "|"
    dis'' fis'' e'' gis''^2 fis'' ais'' gis'' b''^2 \bar "|"
    \break
    % line 8
    \clef treble \key b \major ais''^1 cis'''^3 b''^2 gis''^2 ais'' fis'' gis'' e''^2 \bar "|"
    fis'' dis'' e'' cis''^2 dis'' b' cis'' ais'^2 \bar "|"
    b' gis' ais' fis'^2 gis'^4 e'^1 fis'^2 dis'^2_3 \bar "|"
    e'^3_4 cis'^1_1 dis'^2_3 b^2_\markup \fontsize #-2 \bold \center-column { "2" "II" } \clef bass
    cis'^4 ais^1 b^2 gis^\markup \fontsize #-2 \bold \center-column { "II" "2" } \bar "|"
    ais fis gis e^2_\markup \fontsize #-2 \bold \center-column { "III" } fis dis e cis^\markup
    \fontsize #-2 \bold \center-column { "III" "2" } \bar "||"
  }
}
