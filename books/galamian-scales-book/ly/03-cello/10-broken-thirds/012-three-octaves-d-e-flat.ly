\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p27: broken thirds in three octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key d \minor \positionMark "D Melodic Minor" d,4^1 f,^4 e,^3 g,^0 f,^4 a,^1 g,^0
    bes,^2 \bar "|"
    a,^1 cis^4 b,^2 d^0 cis^4 e^1 d^0 f^2 \bar "|"
    e g f a^0 g^4 bes!^1 a^0 cis'^2_3 \bar "|"
    b^1_1 d'^3_4 cis'^2_3 e'^2_3 \clef tenor d'^1_1 f'^3_4 e'^2_3 g'^2 \bar "|"
    f'^1 a'^3 g'^2 bes'!^2 a'^1 cis''^3 b'^2 d''^2 \bar "|"
    \break
    % line 2
    \clef tenor \key d \minor cis''^1 e''^3 d''^2 bes'^2 c''^3 a'^1 bes'^2 g'^2 \bar "|"
    a'^3 f'^1 g' e'^2_3 f'^3_4 d'^1_1 e'^2_3 c'^2 \bar "|"
    \clef bass d'^4 bes c' a^0 bes^1 g^4 a^0 f^2 \bar "|"
    g e f d^0 e^1 c^4 d^0 bes,^2 \bar "|"
    c a, bes, g,^0 a,^1 f,^4 g,^0 e,^3 \bar "||"
    \break
    % line 3
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key bes \major
    \positionMark "B-Flat Major" bes,^2 d^0 c^4 ees^1 d^0 f^2 ees g \bar "|"
    f a^0 g^4 bes^1 a^0 c'^2_3 bes^1_1 d'^2_3 \bar "|"
    \clef treble c'^1_1 ees'^3_4 d'^2_3 f'^2 ees'^1 g'^4 f'^2 a'^2 \bar "|"
    g'^1 bes'^3 a'^2 c''^2 bes'^1 d''^3 c''^2 ees''^2 \bar "|"
    d'' f'' ees'' g''^2 f'' a'' g'' bes''^2 \bar "|"
    \break
    % line 4
    \clef treble \key bes \major a''^1 c'''^3 bes''^2 g''^2 a''^3 f''^1 g''^2 ees''^2 \bar "|"
    f''^3 d''^1 ees'' c''^2 d'' bes' c'' a'^2 \bar "|"
    bes' g' a' f'^2 g'^4 ees' f' d'^2_3 \bar "|"
    ees'^3_4 c'^1_1 d'^2_3 bes^1_1 \clef bass c'^2_3 a^0 bes^1 g^4 \bar "|"
    a^0 f^2 g ees f d^0 ees^1 c^4 \bar "||"
    \break
    % line 5
    \clef bass \key g \minor \positionMark "G Melodic Minor" g,^0 bes,^2 a,^1 c^4 bes,^2 d^0 c^4
    ees^1 \bar "|"
    d^0 fis^3 e^1 g^4 fis a^0 g^4 bes^1 \bar "|"
    a^0 c'^2_3 bes^1_1 d'^2_3 \clef treble c'^1_1 ees'!^3_4 d'^2_3 fis'^2_3 \bar "|"
    e'^1_1 g'^3_4 fis'^2_3 a'^2 g'^1 bes'^3 a'^2 c''^2 \bar "|"
    bes' d'' c'' ees''!^2 d'' fis'' e'' g''^2 \bar "|"
    \break
    % line 6
    \clef treble \key g \minor fis''^1 a''^3 g''^2 ees''!^2 f''^3 d''^1 ees''^2 c''^2 \bar "|"
    d''^3 bes'^1 c'' a'^2 bes' g' a' f'^2 \bar "|"
    g'^4 ees' f' d'^2_3 ees'^3_4 c'^1_1 d'^2_3 bes^1_1 \bar "|"
    \clef bass c'^2_3 a^0 bes^1 g^4 a^0 f^2 g ees \bar "|"
    f d^0 ees^1 c^4 d^0 bes,^2 c a, \bar "||"
    \break
    % line 7
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key ees \major
    \positionMark "E-Flat Major" ees,^2 g,^0 f,^4 aes,^1 g,^0 bes,^2 aes,^1 c^4 \bar "|"
    bes,^2 d^0 c^4 ees^1 d^0 f^2_3 ees^1_1 g^2_3 \bar "|"
    f^1_1 aes^3_4 g^2_3 bes^2 aes^1 c'^4 bes^2 d'^3_\markup \fontsize #-2 \bold \center-column {
    "I" } \bar "|"
    \clef treble c'^1 ees'^4 d'^3 f'^2 ees'^1 g'^4 f' aes'^2 \bar "|"
    g' bes' aes' c''^2 bes' d'' c'' ees''^2 \bar "|"
    \break
    % line 8
    \clef treble \key ees \major d''^1 f''^3 ees''^2 c''^2 d'' bes' c'' aes'^2 \bar "|"
    bes' g' aes' f'^2 g' ees' f' d'^3 \bar "|"
    \clef bass ees'^4 c'^1 d'^3 bes^2_\markup \fontsize #-2 \bold \center-column { "II" } c' aes
    bes g^2_3 \bar "|"
    aes^3_4 f^1_1 g^2_3 ees^1_1 f^2_3 d^0 ees^1 c^4 \bar "|"
    d^0 bes,^2 c aes, bes, g,^0 aes,^1 f,^4 \bar "||"
  }
}
