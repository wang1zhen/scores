\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p31: broken thirds in three octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key fis \minor \positionMark "F-Sharp Melodic Minor" fis,4^1 a,^4 gis,^3
    b,^2_\markup \fontsize #-2 \bold \center-column { "III" } a, cis b, d^2 \bar "|"
    cis eis^4 dis^2 fis^2_\markup \fontsize #-2 \bold \center-column { "II" } eis gis fis a^2
    \bar "|"
    gis b a cis'^2_\markup \fontsize #-2 \bold \center-column { "3" "I" } b^1_1 d'!^3_4 cis'^2_3
    eis'^2_3 \bar "|"
    \clef treble dis'^1_1 fis'^3_4 eis'^2_3 gis'^2 fis' a' gis' b'^2 \bar "|"
    a' cis'' b' d''!^2 cis'' eis'' dis'' fis''^2 \bar "|"
    \break
    % line 2
    \clef treble \key fis \minor eis''^1 gis''^3 fis''^2 d''!^2 e'' cis'' d'' b'^2 \bar "|"
    cis'' a' b' gis'^2 a' fis' gis' e'^2 \bar "|"
    fis'^4 d' e' cis'^2_3 d'^3_4 b^1_1 cis'^2_3 a^2_\markup \fontsize #-2 \bold \center-column {
    "II" } \bar "|"
    \clef bass b gis a fis^2 gis e fis d^2_\markup \fontsize #-2 \bold \center-column { "III" }
    \bar "|"
    e^4 cis^1 d^2 b,^2 cis a, b, gis, \bar "||"
    \break
    % line 3
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key d \major
    \positionMark "D Major" d,^1 fis,^4 e,^2 g,^0 fis,^4 a,^1 g,^0 b,^2 \bar "|"
    a, cis b, d^0 cis^4 e^1 d^0 fis^3 \bar "|"
    e^1 g^4 fis^3 a^0 g^4 b^1 a^0 cis'^3 \bar "|"
    \clef treble b^1 d'^4 cis'^3 e'^2 d' fis' e' g'^2 \bar "|"
    fis' a' g' b'^2 a' cis'' b' d''^2 \bar "|"
    \break
    % line 4
    \clef treble \key d \major cis''^1 e''^3 d''^2 b'^2 cis'' a' b' g'^2 \bar "|"
    a' fis' g' e'^2 fis' d' e' cis'^2_3 \bar "|"
    d'^3_4 b^1_1 cis'^2_3 a^0 \clef bass b^1 g^4 a^0 fis^3 \bar "|"
    g^4 e^1 fis^3 d^0 e^1 cis^4 d^0 b,^2 \bar "|"
    cis a, b, g,^0 a,^1 fis,^4 g,^0 e,^2 \bar "||"
    \break
    % line 5
    \clef bass \key b \minor \positionMark "B Melodic Minor" b,^2_1 d^0_4 cis^4_3 e^1_2 d^0_1
    fis^2_4 e g^2_\markup \fontsize #-2 \bold \center-column { "II" } \bar "|"
    fis^1 ais^4 gis^2 b^\markup \fontsize #-2 \bold \center-column { "I" "2" } ais^1 cis'^4 b^2
    d'^2_\markup \fontsize #-2 \bold \center-column { "I" } \bar "|"
    \clef treble cis'^1 e'^4 d'^2 fis'^2_3 e'^1_1 g'^3_4 fis'_3 ais'^2 \bar "|"
    gis' b' ais' cis''^2 b' d'' cis'' e''^2 \bar "|"
    d'' fis'' e'' g''^2 fis'' ais'' gis'' b''^2 \bar "|"
    \break
    % line 6
    \clef treble \key b \minor ais''^1 cis'''^3 b''^2 g''^2 a'' fis'' g'' e''^2 \bar "|"
    fis'' d'' e'' cis''^2 d'' b' cis'' a'^2 \bar "|"
    b' g' a' fis'^2_3 g'^3_4 e'^1_1 fis'^2_3 d'^2 \bar "|"
    e'^4 cis' d' b^1 \clef bass cis'^3 a^0 b^1 g^4 \bar "|"
    a^0 fis^3 g^4 e^1 fis^3 d^0 e^1 cis^4 \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key g \major
    \positionMark "G Major" g,^0 b,^3 a, c b, d^0 c^4 e^1 \bar "|"
    d^0 fis^3 e g fis a^0 g^4 b^1 \bar "|"
    a^0 c'^2 b d'^2 \clef treble c'^1 e'^4 d'^2 fis'^2_3 \bar "|"
    e'^1_1 g'^3_4 fis'^2_3 a'^2 g' b' a' c''^2 \bar "|"
    b' d'' c'' e''^2 d'' fis'' e'' g''^2 \bar "|"
    \break
    % line 8
    \clef treble \key g \major fis'' a'' g'' e''^2 fis'' d'' e'' c''^2 \bar "|"
    d'' b' c'' a'^2 b' g' a' fis'^2_3 \bar "|"
    g'^3_4 e'^1_1 fis'_3 d'^2 e' c' d' b^1 \bar "|"
    \clef bass c'^2 a^0 b^1 g^4 a^0 fis^3 g e \bar "|"
    fis d^0 e^1 c^4 d^0 b,^3 c a, \bar "||"
    \break
    % line 9
    \clef bass \key e \minor \positionMark "E Melodic Minor" e,^2_1 g,^0_4 fis,^4_3 a,^1_2 g,^0_1
    b,^3_4 a,^1_2 c^2_\markup \fontsize #-2 \bold \center-column { "III" } \bar "|"
    b,^1 dis^4 cis^2 e^\markup \fontsize #-2 \bold \center-column { "II" "2" } dis fis e
    g^2_\markup \fontsize #-2 \bold \center-column { "II" } \bar "|"
    fis a g b^2_3 a^1_1 c'!^3_4 b_3 dis'^\markup \fontsize #-2 \bold \center-column { "I" "2"
    }_\markup \fontsize #-2 \bold \center-column { "3" "I" } \bar "|"
    \clef treble cis'^1_1 e'^3_4 dis'^2_3 fis'^2_3 e'^1_1 g'^3_4 fis'^2_3 a'^2 \bar "|"
    g' b' a' c''!^2 b' dis'' cis'' e''^2 \bar "|"
    \break
    % line 10
    \clef treble \key e \minor dis''^1 fis''^3 e''^2 c''!^2 d'' b' c'' a'^2 \bar "|"
    b' g' a' fis'^2_3 g'^3_4 e'^1_1 fis'^2_3 d'^2 \bar "|"
    e' c' d' b^1_\markup \fontsize #-2 \bold \center-column { "3" "II" } \clef bass c'^2_4 a^0_1
    b^1_3 g^4_2 \bar "|"
    a^0 fis^3 g^4 e^1_\markup \fontsize #-2 \bold \center-column { "2" "III" } fis^3 d^0 e^1 c^4_2
    \bar "|"
    d^0 b,^3 c a,^1_\markup \fontsize #-2 \bold \center-column { "2" "IV" } b, g,^0 a,^1 fis,^4_3
    \bar "||"
    \once \override NoteHead.duration-log = #0 e,1^2_1 \bar "||"
  }
}
