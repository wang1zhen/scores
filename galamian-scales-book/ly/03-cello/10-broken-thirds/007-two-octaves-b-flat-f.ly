\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p11: broken thirds in two octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key bes \major \positionMark "B-Flat Major" bes,4^2 d^0 c ees d^0 f ees g \bar "|"
    f^2 a^0 g bes a^0 c' bes d' \bar "|"
    \clef tenor c'^2 ees'^2 d'^1 f'^4 ees'^2 g'^2 f'^1 a'^3 \bar "|"
    g'^2 bes'^2 a'^1 c''^3 bes'^2 g'^2 a'^3 f'^1 \bar "|"
    g'^2 ees'^2 f'^4 d'^1 ees'^2 c'^2 d'^4 bes^1 \bar "|"
    \break
    % line 2
    \clef bass \key bes \major c' a^0 bes g a^0 f g ees \bar "|"
    f d^0 ees c d^0 bes, c d^0 \bar "||"
    \positionMark "G Melodic Minor" g,^0 bes,^2 a, c bes, d^0 c ees \bar "|"
    d^0 fis^3 e g fis a^0 g bes \bar "|"
    a^0 c' bes d' \clef tenor c'^2 ees'^2 d'^1 fis'^4 \bar "|"
    \break
    % line 3
    \clef tenor \key g \minor e'^2 g'^2 fis'^1 a'^3 g'^2 ees'^2 f'^4 d'^1 \bar "|"
    ees'^2 c'^2 d'^4 bes^1 \clef bass c'^2 a^0 bes g \bar "|"
    a^0 f g ees f d^0 ees c \bar "|"
    d^0 bes, c a, bes, g,^0 aes, bes, \bar "||"
    \break
    % line 4
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key ees \major
    \positionMark "E-Flat Major" ees,^2 g,^0 f, aes, g,^0 bes, aes, c \bar "|"
    bes, d^0 c ees d^0 f ees g \bar "|"
    f^2 aes^2 g^1 bes^4 aes^2 c'^2_\markup \fontsize #-2 \bold \center-column { "I" } bes^1 d'^4
    \bar "|"
    c'^2 ees'^2 d'^1 f'^4 ees'^2 c'^2 d'^4 bes^1 \bar "|"
    c'^2 aes^2 bes^4 g^1 aes^2 f^2 g^4 ees^1 \bar "|"
    \break
    % line 5
    \clef bass \key ees \major f d^0 ees c d^0 bes, c aes, \bar "|"
    bes, g,^0 aes, f, g,^0 ees, f, g, \bar "||"
    \positionMark "C Melodic Minor" c,^0 ees, d, f, ees, g,^0 f, aes, \bar "|"
    g, b,^3 a, c b, d^0 c ees \bar "|"
    d^0 f ees g f^2 aes^2 g^1 b^4 \bar "|"
    \break
    % line 6
    \clef bass \key c \minor a^2 c'^2_\markup \fontsize #-2 \bold \center-column { "I" } b^1 d'^4
    c'^2 aes^2 bes^4 g^1 \bar "|"
    aes^2 f^2 g^4 ees^1 f d^0 ees c \bar "|"
    d^0 bes, c aes, bes, g,^0 aes, f, \bar "|"
    g,^0 ees, f, d, ees, c,^0 des, ees, \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key aes \major
    \positionMark "A-Flat Major" aes,^1_1 c^2_3 bes,^1_1 des^3_4 c^2_3 ees^2 des^1 f^4 \bar "|"
    ees^2 g^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } f^1_1 aes^3_4 g^2_3 bes^2
    aes^1 c'^4 \bar "|"
    \clef tenor bes^2 des'^2_\markup \fontsize #-2 \bold \center-column { "I" } c'^1 ees'^4 des'^2
    f'^2 ees'^1 g'^4 \bar "|"
    f'^2 aes'^2 g'^1 bes'^3 aes'^2 f'^2 g'^4 ees'^1 \bar "|"
    f'^2 des'^2 ees'^4 c'^1 des'^2 bes^2 c'^4 aes^1 \bar "|"
    \break
    % line 8
    \clef bass \key aes \major bes^2 g^2_3 aes^3_4 f_1 g^2_3 ees^2 f^4 des^1 \bar "|"
    ees^2 c^2_3 des^3_4 bes,^1_1 c_3 aes,^1 bes,^2 c^4 \bar "||"
    \positionMark "F Melodic Minor" f,^4 aes,^2 g,^1 bes,^4 aes,^2 c^2_\markup \fontsize #-2 \bold
    \center-column { "3" "III" } bes,^1_1 des^3_4 \bar "|"
    c^2_3 e^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } d^1_1 f^3_4 e^2_3 g^2_3 f^1_1
    aes^3_4 \bar "|"
    g^2_3 bes^2 aes^1 c'^4 \clef tenor bes^2 des'^2_\markup \fontsize #-2 \bold \center-column {
    "I" } c'^1 e'^4 \bar "|"
    \break
    % line 9
    \clef tenor \key f \minor d'^2 f'^2 e'^1 g'^4 f'^2 des'^2 ees'^4 c'^1 \bar "|"
    des'^2 bes^2 c'^4 aes^1 \clef bass bes^2 g^2_3 aes^3_4 f^1_1 \bar "|"
    g^2_3 ees^2 f^4 des^1 ees^2 c^2_3 des^3_4 bes,^1_1 \bar "|"
    c^2_3 aes,^2 bes,^4 g,^1 aes, f,^1 ges, aes, \bar "||"
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key des \major
  }
}
