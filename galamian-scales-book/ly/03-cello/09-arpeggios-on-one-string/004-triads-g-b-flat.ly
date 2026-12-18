\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 9, source PDF p100: triads, bars 29-44
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 15
    \clef bass \key c \major
    \positionMark "G Major" g,4^1 b,^1 d^3 g^1_\thumbSign b^3_1 d'^1_2
    g'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } d'^1_2 b^3_1 g^1_\thumbSign
    d^3 b,^1
    \bar "|"
    \positionMark "G Minor" g,4^1 bes,^1 d^3 g^1_\thumbSign bes^3_1 d'^1_2
    g'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } d'^1_2 bes^3_1 g^1_\thumbSign
    d^3 bes,^1
    \bar "|"
    \break
    % line 16
    \clef bass \key c \major
    \positionMark "Diminished" g,4^1 bes,^1 des^3 g^1_\thumbSign bes^3_1 des'^1_2
    g'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } des'^1_2 bes^3_1
    g^1_\thumbSign des^3 bes,^1
    \bar "|"
    \positionMark "Augmented" g,4^1 b,^1 dis^3 g^1_\thumbSign b^3_1 dis'^1_2
    g'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } dis'^1_2 b^3_1 g^1_\thumbSign
    dis^3 b,^1
    \bar "|"
    \break
    % line 17
    \clef bass \key c \major
    \positionMark "A-Flat Major" aes,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    c^1 ees^3 aes^1_\thumbSign c'^3_1 ees'^1_2
    aes'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } ees'^1_2 c'^3_1
    aes^1_\thumbSign ees^3 c^1
    \bar "|"
    \positionMark "A-Flat Minor" aes,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    ces^1 ees^3 aes^1_\thumbSign ces'^3_1 ees'^1_2
    aes'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } ees'^1_2 ces'^3_1
    aes^1_\thumbSign ees^3 ces^1
    \bar "|"
    \break
    % line 18
    \clef bass \key c \major
    \positionMark "Diminished" gis,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    b,^1 d^3 gis^1_\thumbSign b^3_1 d'^1_2
    gis'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } d'^1_2 b^3_1
    gis^1_\thumbSign d^3 b,^1
    \bar "|"
    \positionMark "Augmented" aes,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    c^1 e!^3 aes^1_\thumbSign c'^3_1 e'!^1_2
    aes'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } e'^1_2 c'^3_1
    aes^1_\thumbSign e^3 c^1
    \bar "|"
    \break
    % line 19
    \clef bass \key c \major
    \positionMark "A Major" a,!4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" } cis^1
    e^3 a!^1_\thumbSign cis'^3_1 e'^1_2 a'!^3_3 e'^1_2 cis'^3_1 a^1_\thumbSign e^3 cis^1
    \bar "|"
    \positionMark "A Minor" a,4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" } c!^1
    e^3 a^1_\thumbSign c'!^3_1 e'^1_2 a'^3_3 e'^1_2 c'^3_1 a^1_\thumbSign e^3 c^1
    \bar "|"
    \break
    % line 20
    \clef bass \key c \major
    \positionMark "Diminished" a,4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" } c^1
    ees^3 a^1_\thumbSign c'^3_1 ees'^1_2 a'^3_3 ees'^1_2 c'^3_1 a^1_\thumbSign ees^3 c^1
    \bar "|"
    \positionMark "Augmented" a,4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" }
    cis^1 eis^3 a^1_\thumbSign cis'^3_1 eis'^1_2 a'^3_3 eis'^1_2 cis'^3_1 a^1_\thumbSign eis^3
    cis^1
    \bar "|"
    \break
    % line 21
    \clef bass \key c \major
    \positionMark "B-Flat Major" bes,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    d^1 f^3 bes^1_\thumbSign d'^3_1 f'^1_2 bes'^3_3 f'^1_2 d'^3_1 bes^1_\thumbSign f^3 d^1
    \bar "|"
    \positionMark "B-Flat Minor" bes,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    des^1 f^3 bes^1_\thumbSign des'^3_1 f'^1_2 bes'^3_3 f'^1_2 des'^3_1 bes^1_\thumbSign f^3
    des^1
    \bar "|"
    \break
    % line 22
    \clef bass \key c \major
    \positionMark "Diminished" ais,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    cis^1 e^3 ais^1_\thumbSign cis'^3_1 e'^1_2 ais'^3_3 e'^1_2 cis'^3_1 ais^1_\thumbSign e^3
    cis^1
    \bar "|"
    \positionMark "Augmented" bes,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    d^1 fis^3 bes^1_\thumbSign d'^3_1 fis'^1_2 bes'^3_3 fis'^1_2 d'^3_1 bes^1_\thumbSign fis^3
    d^1
    \bar "|"
    \break
  }
}
