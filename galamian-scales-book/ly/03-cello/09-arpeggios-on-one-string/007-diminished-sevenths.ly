\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 9, source PDF p102: diminished sevenths
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 16/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key c \major
    c,4^0 ees,^2 ges,^1 a,!^4 c^1 ees^3 ges^1_1 a!^2_3 c'^3_4 a^2_3 ges^1_1 ees^3 c^1 a,^4
    ges,^1 ees,^2
    \bar "|"
    cis,4^1 e,!^4 g,!^1 bes,^4 cis^1 e!^3 g!^1_1 bes^2_3 cis'^3_4 bes^2_3 g^1_1 e^3 cis^1
    bes,^4 g,^1 e,^4
    \bar "|"
    \break
    % line 2
    \clef bass \key c \major
    d,4^1 f,^4 aes,^1 b,!^4 d^1 f^3 aes^1_1 b!^2_3 d'^3_4 b^2_3 aes^1_1 f^3 d^1 b,^4 aes,^1
    f,^4
    \bar "|"
    dis,4^1 fis,^4 a,!^1 c^3 dis^1 fis^3 a!^1_1 c'^2_3 dis'^3_4 c'^2_3 a^1_1 fis^3 dis^1 c^4
    a,^1 fis,^4
    \bar "|"
    \break
    % line 3
    \clef bass \key c \major
    e,4^1 g,^4 bes,^1 cis^3 e^1 g^3 bes^1_1 cis'^2_3 e'^3_4 cis'^2_3 bes^1_1 g^3 e^1 cis^3
    bes,^1 g,^4
    \bar "|"
    f,4^1 aes,^4 b,!^1 d^3 f^1 aes^3 b!^1_1 d'^2_3 f'^3_4 d'^2_3 b^1_1 aes^3 f^1 d^3 b,^1
    aes,^4
    \bar "|"
    \break
    % line 4
    \clef bass \key c \major
    fis,4^1 a,!^4 c^1 ees^3 fis^1 a!^3 c'^1_1 ees'^2_3 fis'^3_4 ees'^2_3 c'^1_1 a^3 fis^1 ees^3
    c^1 a,^4
    \bar "|"
    g,4^1 bes,^4 des^1 e!^3 g^1 bes^3 des'^1_1 e'!^2_3 g'^3_4 e'^2_3 des'^1_1 bes^3 g^1 e^3
    des^1 bes,^4
    \bar "|"
    \break
    % line 5
    \clef bass \key c \major
    gis,4^1 b,!^4 d!^1 f^3 gis^1 b!^3 d'!^1_1 f'^2_3 gis'^3_4 f'^2_3 d'^1_1 b^3 gis^1 f^3 d^1
    b,^4
    \bar "|"
    a,4^1 c^\markup \fontsize #-2 \bold \center-column { "(3)" "4" } ees^1 ges^3 a^1 c'^3
    ees'^1_1 ges'^2_3 a'^3_4 ges'^2_3 ees'^1_1 c'^3 a^1 ges^3 ees^1
    c^\markup \fontsize #-2 \bold \center-column { "(3)" "4" }
    \bar "|"
    \break
    % line 6
    \clef bass \key c \major
    ais,4^1 cis^\markup \fontsize #-2 \bold \center-column { "(3)" "4" } e!^1 g!^3 ais^1 cis'^3
    e'!^1_1 g'!^2_3 ais'^3_4 g'^2_3 e'^1_1 cis'^3 ais^1 g^3 e^1
    cis^\markup \fontsize #-2 \bold \center-column { "(3)" "4" }
    \bar "|"
    b,4^1 d^\markup \fontsize #-2 \bold \center-column { "(3)" "4" } f^1 aes^3 b^1 d'^3 f'^1_1
    aes'^2_3 b'^3_4 aes'^2_3 f'^1_1 d'^3 b^1 aes^3 f^1
    d^\markup \fontsize #-2 \bold \center-column { "(3)" "4" }
    \bar "||"
    \once \override NoteHead.duration-log = #0
    c4^2 s4*2
    \bar "|."
  }
}
