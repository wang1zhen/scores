\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p28: broken thirds in three octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key c \minor \positionMark "C Melodic Minor" c,4^0 ees,^2 d, f, ees, g,^0 f,^4
    aes,^1 \bar "|"
    g,^0 b,^3 a, c b, d^0 c^4 ees^1 \bar "|"
    d^0 f^2_3 ees^1_1 g^2_3 f^1_1 aes^3_4 g^2_3 b^2_3 \bar "|"
    a^1_1 c'^3_4 b^2_3 d'^2_\markup \fontsize #-2 \bold \center-column { "3" "I" } \clef tenor
    c'^1_1 ees'^3_4 d'^2_3 f'^2 \bar "|"
    ees'^1 g'^4 f' aes'^2 g' b' a' c''^2 \bar "|"
    \break
    % line 2
    \clef tenor \key c \minor b' d'' c'' aes'^2 bes' g' aes' f'^2 \bar "|"
    g'^4 ees' f' d'^2_3 ees'^3_4 c'^1_1 d'^2_3 bes^2_\markup \fontsize #-2 \bold \center-column {
    "II" } \bar "|"
    \clef bass c'^4 aes^1 bes^2 g^2_3 aes_4 f_1 g^2_3 ees^1_1 \bar "|"
    f^2_3 d^0 ees^1 c^4 d^0 bes,^2 c aes, \bar "|"
    bes, g,^0 aes,^1 f,^4 g,^0 ees,^2 f, d, \bar "||"
    \break
    % line 3
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key aes \major
    \positionMark "A-Flat Major" aes,^1 c^4 bes,^2 des^2 c ees des f^2_\markup \fontsize #-2 \bold
    \center-column { "II" } \bar "|"
    ees g f aes^2 g bes aes c'^2_\markup \fontsize #-2 \bold \center-column { "3" "I" } \bar "|"
    \clef treble bes^1_1 des'^3_4 c'^2_3 ees'^2 des' f'^4 ees' g'^2_3 \bar "|"
    f'^1_1 aes'^3_4 g'^2_3 bes'^2 aes' c'' bes' des''^2 \bar "|"
    c'' ees'' des'' f''^2 ees'' g'' f'' aes''^2 \bar "|"
    \break
    % line 4
    \clef treble \key aes \major g''^1 bes''^3 aes''^2 f''^2 g'' ees'' f'' des''^2 \bar "|"
    ees'' c'' des'' bes'^2 c'' aes' bes' g'^2_3 \bar "|"
    aes'^3_4 f'^1_1 g'_3 ees'^2 f' des' ees' c'^2_3 \bar "|"
    des'^3_4 bes^1_1 c'^2_3 aes^2_\markup \fontsize #-2 \bold \center-column { "II" } \clef bass
    bes^4 g aes f^2 \bar "|"
    g ees f des^2_\markup \fontsize #-2 \bold \center-column { "III" } ees c des bes,^2 \bar "||"
    \break
    % line 5
    \clef bass \key f \minor \positionMark "F Melodic Minor" f,^4 aes,^1 g,^0 bes,^2 aes, c bes,
    des^2 \bar "|"
    c e d^2 f^2_\markup \fontsize #-2 \bold \center-column { "II" } e g f aes^2 \bar "|"
    g bes aes c'^2_\markup \fontsize #-2 \bold \center-column { "3" "I" } bes^1_1 des'!^3_4 c'^2_3
    e'^2_3 \bar "|"
    \clef treble d'^1_1 f'^3_4 e'^2_3 g'^2_3 f'^1_1 aes'^3_4 g'^2_3 bes'^2 \bar "|"
    aes' c'' bes' des''!^2 c'' e'' d'' f''^2 \bar "|"
    \break
    % line 6
    \clef treble \key f \minor e''^1 g''^3 f''^2 des''!^2 ees'' c'' des'' bes'^2 \bar "|"
    c'' aes' bes' g'^2_3 aes'^3_4 f'^1_1 g'^2_3 ees'^2 \bar "|"
    f'^4 des'^1 ees'^2 c'^2_3 des'^3_4 bes^1_1 c'^2_3 aes^2_\markup \fontsize #-2 \bold
    \center-column { "II" } \bar "|"
    \clef bass bes^4 g^1 aes^2 f^2 g ees f des^2_\markup \fontsize #-2 \bold \center-column { "III"
    } \bar "|"
    ees c des bes,^2 c aes, bes, g,^0 \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key des \major
    \positionMark "D-Flat Major" des,^1 f,^4 ees,^2 ges,^2 f, aes, ges, bes,^2_\markup \fontsize
    #-2 \bold \center-column { "III" } \bar "|"
    aes, c bes, des^2 c ees des f^2_\markup \fontsize #-2 \bold \center-column { "3" "II" }
    \bar "|"
    ees^1_1 ges^3_4 f^2_3 aes^2 ges^1 bes^4 aes^2 c'^2_\markup \fontsize #-2 \bold \center-column {
    "3" "I" } \bar "|"
    bes^1_1 des'^3_4 c'^2_3 ees'^2 \clef treble des'^1 f'^4 ees'^2 ges'^2 \bar "|"
    f'^1 aes'^4 ges'^2 bes'^2 aes' c'' bes' des''^2 \bar "|"
    \break
    % line 8
    \clef treble \key des \major c''^1 ees''^3 des''^2 bes'^2 c'' aes' bes' ges'^2 \bar "|"
    aes'^4 f' ges' ees'^2 f' des' ees' c'^2_3 \bar "|"
    des'^3_4 bes^1_1 c'^2_3 aes^2_\markup \fontsize #-2 \bold \center-column { "II" } \clef bass
    bes ges aes f^2_3 \bar "|"
    ges^3_4 ees^1_1 f^2_3 des^2_\markup \fontsize #-2 \bold \center-column { "III" } ees c des
    bes,^2 \bar "|"
    c aes, bes, ges,^2_\markup \fontsize #-2 \bold \center-column { "IV" } aes, f, ges,
    ees,^\markup \fontsize #-2 \bold \center-column { "(1)" "2" } \bar "||"
  }
}
