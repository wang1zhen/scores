\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p14: broken thirds in two octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key g \major \positionMark "G Major" g,4^0 b,^3 a, c b, d^0_2 c_1 e_4 \bar "|"
    d^0_2 fis^3 e g fis a^0_2 g_1 b_4 \bar "|"
    \clef tenor a^0_2 c'^2 b d' c' e'^2 d'^1 fis'^4 \bar "|"
    e'^2 g'^2 fis'^1 a'^3 g'^2 e'^2 fis'^4 d'^1 \bar "|"
    e'^2 c'^2 d'^4 b^1 \clef bass c' a^0_2 b_4 g_1 \bar "|"
    \break
    % line 2
    \clef bass \key g \major a^0_2 fis^3 g e fis d^0_2 e_4 c_1 \bar "|"
    d^0_2 b,^3 c a, b, g,^0 a, b, \bar "||"
    \positionMark "E Melodic Minor" e,^2 g,^0_2 fis,^4_1 a,^1_4 g,^0_2 b,^3 a,^1 c^4 \bar "|"
    b,^3 dis^3 cis^1 e^4 dis^3 fis^3_\markup \fontsize #-2 \bold \center-column { "II" } e^1 g^4
    \bar "|"
    fis^3 a^0_2 g^4_1 b^1_4 a^0_2 c'^2 b^1 dis'^4 \bar "|"
    \break
    % line 3
    \clef bass \key e \minor cis'^2 e'^2 dis'^1 fis'^4 e'^2 c'^2 d'^4 b^1 \bar "|"
    c'^2 a^0_2 b^1_4 g^4_1 a^0_2 fis^3 g^4 e^1 \bar "|"
    fis^3 d^0_2 e^1_4 c^4_1 d^0_2 b,^3_2 c^4_3 a,^1_1 \bar "|"
    b,^3_2 g,^0 a,^1 fis,^4_3 g,^0_4 e,^2_1 f,^3_2 g,^0_4 \bar "||"
    \once \override NoteHead.duration-log = #0 c,1^0 \bar "||"
  }
}
