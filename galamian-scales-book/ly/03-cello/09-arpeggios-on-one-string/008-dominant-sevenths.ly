\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 9, source PDF p103: dominant sevenths (first inversion)
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 16/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key c \major
    c,4^0 ees,^2 ges,^2 aes,^4 c^1 ees^3 ges^1 aes^2 c'^3_4 aes^2 ges^1 ees^3 c^1 aes,^4 ges,^2
    ees,^2_3
    \bar "|"
    cis,4^1 e,!^4 g,!^2 a,!^4 cis^1 e!^3 g!^1 a!^2 cis'^3_4 a^2 g^1 e^3 cis^1 a,^4 g,^2 e,^4_3
    \bar "|"
    \break
    % line 2
    \clef bass \key c \major
    d,4^1 f,^4 aes,^2 bes,^4 d^1 f^3 aes^1 bes^2 d'^3_4 bes^2 aes^1 f^3 d^1 bes,^4 aes,^2
    f,^4_3
    \bar "|"
    dis,4^1 fis,^4 a,!^2 b,!^4 dis^1 fis^3 a!^1 b!^2 dis'^3_4 b^2 a^1 fis^3 dis^1 b,^4 a,^2
    fis,^4_3
    \bar "|"
    \break
    % line 3
    \clef bass \key c \major
    e,4^1 g,^4 bes,^2 c^3 e^1 g^3 bes^1 c'^2 e'^3_4 c'^2 bes^1 g^3 e^1 c^3 bes,^2 g,^4_3
    \bar "|"
    eis,4^1 gis,^4 b,!^2 cis^3 eis^1 gis^3 b!^1 cis'^2 eis'^3_4 cis'^2 b^1 gis^3 eis^1 cis^3
    b,^2 gis,^4_3
    \bar "|"
    \break
    % line 4
    \clef bass \key c \major
    fis,4^1 a,^4 c!^2 d^3 fis^1 a^3 c'!^1 d'^2 fis'^3_4 d'^2 c'^1 a^3 fis^1 d^3 c^2 a,^4_3
    \bar "|"
    g,4^1 bes,^4 des^2 ees^3 g^1 bes^3 des'^1 ees'^2 g'^3_4 ees'^2 des'^1 bes^3 g^1 ees^3 des^2
    bes,^4_3
    \bar "|"
    \break
    % line 5
    \clef bass \key c \major
    gis,4^1 b,!^4 d!^2 e!^3 gis^1 b!^3 d'!^1 e'!^2 gis'^3_4 e'^2 d'^1 b^3 gis^1 e^3 d^2 b,^4_3
    \bar "|"
    a,4^1_1 c^4_3 ees^2 f^3 a^1 c'^3 ees'^1 f'^2 a'^3_4 f'^2 ees'^1 c'^3 a^1 f^3 ees^2 c^4_3
    \bar "|"
    \break
    % line 6
    \clef bass \key c \major
    ais,4^1_1 cis^4_3 e!^2 fis^3 ais^1 cis'^3 e'!^1 fis'^2 ais'^3_4 fis'^2 e'^1 cis'^3 ais^1
    fis^3 e^2 cis^4_3
    \bar "|"
    b,4^1_1 d^4_3 f^2 g^3 b^1 d'^3 f'^1 g'^2 b'^3_4 g'^2 f'^1 d'^3 b^1 g^3 f^2 d^4_3
    \bar "||"
    \once \override NoteHead.duration-log = #0
    c4^2 s4*2
    \bar "|."
  }
}
