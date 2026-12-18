\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p10: broken thirds in two octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key c \major \positionMark "C Major" c,4^0 e,^3 d,^1 f,^4 e,^3 g,^0 f,^4 a,^1
    \bar "|"
    g,^0 b,^3 a, c b, d^0 c e \bar "|"
    d^0 f^2 e g f a^0 g b \bar "|"
    a^0 c'^2 b d' c' a^0 b^1 g^4 \bar "|"
    a^0 f^2 g e f d^0 e c \bar "|"
    \break
    % line 2
    \clef bass \key c \major d^0 b,^3 c a, b, g,^0 a, f, \bar "|"
    g,^0 e,^3 f, d, e, c,^0 d, e, \bar "||"
    \positionMark "A Melodic Minor" a,^1 c^4 b,^3 d^0 c^4 e^1 d^0 f^2 \bar "|"
    e^1 gis^4 fis^2 a^0 gis b a^0 c'^2 \bar "|"
    \clef tenor b^1 d'^2 c'^1 e'^4 d'^2 f'^2 e'^1 gis'^4 \bar "|"
    \break
    % line 3
    \clef tenor \key a \minor fis'^2 a'^2 gis'^1 b'^3 a'^2 f'^2 g'^4 e'^1 \bar "|"
    f'^2 d'^2 e'^4 c'^1 d'^2 b^1 c'^2 a^0 \bar "|"
    \clef bass b^1 g^4 a^0 f^2 g e f d^0 \bar "|"
    e c d^0 b,^3 c a, bes, c \bar "||"
    \break
    % line 4
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key f \major
    \positionMark "F Major" f,^4 a,^1 g,^0 bes,^2 a,^1 c^4 bes,^2 d^0 \bar "|"
    c^4 e^1 d^0 f^2 e g f a^0 \bar "|"
    g bes a^0 c'^2 \clef tenor bes^1 d'^2 c'^1 e'^4 \bar "|"
    d'^2 f'^2 e'^1 g'^4 f'^2 d'^2 e'^4 c'^1 \bar "|"
    d'^2 bes^1 c'^2 a^0 \clef bass bes^1 g^4 a^0 f^2 \bar "|"
    \break
    % line 5
    \clef bass \key f \major g e f d^0 e c d^0 bes,^2 \bar "|"
    c a, bes, g,^0 a, f, g,^0 a, \bar "||"
    \positionMark "D Melodic Minor" d,^1 f,^4 e,^3 g,^0 f,^4 a,^1 g,^0 bes,^2 \bar "|"
    a,^1 cis^4 b,^2 d^0 cis e d^0 f^2 \bar "|"
    e g f a^0 g bes a cis' \bar "|"
    \break
    % line 6
    \clef bass \key d \minor b^1 d'^2 cis'^1 e'^4 d'^\markup \fontsize #-2 \bold \center-column {
    "(4)" "2" } bes^1 c'^2 a^0 \bar "|"
    bes^1 g^4 a^0 f^2 g e f d^0 \bar "|"
    e c d^0 bes,^2 c a, bes, g,^0 \bar "|"
    a, f, g,^0 e,^3 f, d, ees, f, \bar "||"
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key bes \major
  }
}
