\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p26: broken thirds in three octaves
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 8/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 1
    \clef bass \key c \major \positionMark "C Major" c,4^0 e,^3 d,^1 f,^4 e,^3 g,^0_2 f,^4_1 a,^1_4
    \bar "|"
    g,^0_2 b,^3 a, c b, d^0_2 c^4_1 e^1_4 \bar "|"
    d^0_2 f^2 e g f a^0_2 g^4_1 b^1_4 \bar "|"
    a^0_2 c'^2 b^1 d'^2 \clef tenor c'^1 e'^4 d'^2 f'^2 \bar "|"
    e' g' f' a'^2 g' b' a' c''^2 \bar "|"
    \break
    % line 2
    \clef tenor \key c \major b'^1 d''^3 c''^2 a'^2 b' g' a' f'^2 \bar "|"
    g' e' f' d'^2 e' c' d' b^1 \bar "|"
    \clef bass c'^2 a^0_2 b^1_4 g^4_1 a^0_2 f^2_2 g e \bar "|"
    f^2 d^0_2 e^1_4 c^4_1 d^0_2 b,^3 c^4 a,^1 \bar "|"
    b, g,^0_2 a,^1_4 f,^4_1 g,^0_2 e,^3 f, d, \bar "||"
    \break
    % line 3
    \clef bass \key a \minor \positionMark "A Melodic Minor" a,^1 c^4 b,^3 d^0 c^4 e^1 d^0 f^2
    \bar "|"
    e^1 gis^4 fis^2 a^0 gis^4 b^1 a^0 c'^2 \bar "|"
    \clef treble b^1 d'^4 c'^2 e'^2_3 d'^1_1 f'!^3_4 e'^2_3 gis'^2 \bar "|"
    fis'^1 a'^3 gis'^2 b'^2 a'^1 c''^3 b'^2 d''^2 \bar "|"
    c''^1 e''^3 d''^2 f''!^2 e''^1 gis''^3 fis''^2 a''^2 \bar "|"
    \break
    % line 4
    \clef treble \key a \minor gis''^1 b''^3 a''^2 f''^2 g''^3 e''^1 f''^2 d''^2 \bar "|"
    e''^3 c''^1 d''^2 b'^2 c''^3 a'^1 b'^2 g'^2 \bar "|"
    a'^3 f'^1 g'^2 e'^2_3 f'^3_4 d'^1_1 e'^2_3 c'^2 \bar "|"
    \clef bass d'^4 b c' a^0 b^1 g^4 a^0 f^2 \bar "|"
    g e f d^0 e^1 c^4 d^0 b,^3 \bar "||"
    \break
    % line 5
    \clef bass \once \set Staff.explicitKeySignatureVisibility = #all-visible \key f \major
    \positionMark "F Major" f,^4 a,^1 g,^0 bes,^2 a,^1 c^4 bes,^2 d^0 \bar "|"
    c^4 e^1 d^0 f^2 e g f a^0 \bar "|"
    g^4 bes^1 a^0 c'^2 \clef treble bes^1 d'^4 c'^2 e'^2_3 \bar "|"
    d'^1_1 f'^3_4 e'^2_3 g'^2 f'^1 a'^3 g'^2 bes'^2 \bar "|"
    a'^1 c''^3 bes'^2 d''^2 c''^1 e''^3 d''^2 f''^2 \bar "|"
    \break
    % line 6
    \clef treble \key f \major e''^1 g''^3 f''^2 d''^2 e''^3 c''^1 d''^2 bes'^2 \bar "|"
    c''^3 a'^1 bes'^2 g'^2 a'^3 f'^1 g'^2 e'^2_3 \bar "|"
    \clef bass f'^3_4 d'^1_1 e'^2_3 c'^2 d'^4 bes c' a^0 \bar "|"
    bes^1 g^4 a^0 f^2 g e f d^0 \bar "|"
    e^1 c^4 d^0 bes,^2 c a, bes, g,^0 \bar "||"
  }
}
