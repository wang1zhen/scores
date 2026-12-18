\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 9, source PDF p99: triads, bars 13-28
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 7
    \clef bass \key c \major
    \positionMark "E-Flat Major" ees,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    g,^1 bes,^4 ees^1_\thumbSign g^3_1 bes^1_2
    ees'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } bes^1_2 g^3_1
    ees^1_\thumbSign bes,^4 g,^1
    \bar "|"
    \positionMark "E-Flat Minor" ees,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    ges,^1 bes,^4 ees^1_\thumbSign ges^3_1 bes^1_2
    ees'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } bes^1_2 ges^3_1
    ees^1_\thumbSign bes,^4 ges,^1
    \bar "|"
    \break
    % line 8
    \clef bass \key c \major
    \positionMark "Diminished" dis,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    fis,^1 a,^4 dis^1_\thumbSign fis^3_1 a^1_2
    dis'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } a^1_2 fis^3_1
    dis^1_\thumbSign a,^4 fis,^1
    \bar "|"
    \positionMark "Augmented" ees,4^\markup \fontsize #-2 \bold \center-column { "(2)" "1" }
    g,^1 b,!^4 ees^1_\thumbSign g^3_1 b!^1_2
    ees'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } b^1_2 g^3_1
    ees^1_\thumbSign b,^4 g,^1
    \bar "|"
    \break
    % line 9
    \clef bass \key c \major
    \positionMark "E Major" e,!4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" }
    gis,^1 b,^4 e!^1_\thumbSign gis^3_1 b^1_2
    e'!^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } b^1_2 gis^3_1 e^1_\thumbSign
    b,^4 gis,^1
    \bar "|"
    \positionMark "E Minor" e,4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" } g,!^1
    b,^4 e^1_\thumbSign g!^3_1 b^1_2
    e'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } b^1_2 g^3_1 e^1_\thumbSign
    b,^4 g,^1
    \bar "|"
    \break
    % line 10
    \clef bass \key c \major
    \positionMark "Diminished" e,4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" }
    g,^1 bes,^4 e^1_\thumbSign g^3_1 bes^1_2
    e'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } bes^1_2 g^3_1 e^1_\thumbSign
    bes,^4 g,^1
    \bar "|"
    \positionMark "Augmented" e,4^\markup \fontsize #-2 \bold \center-column { "(3)" "1" }
    gis,^1 c^3 e^1_\thumbSign gis^3_1 c'^1_2
    e'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } c'^1_2 gis^3_1 e^1_\thumbSign
    c^3 gis,^1
    \bar "|"
    \break
    % line 11
    \clef bass \key c \major
    \positionMark "F Major" f,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" } a,^1
    c^3 f^1_\thumbSign a^3_1 c'^1_2
    f'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } c'^1_2 a^3_1 f^1_\thumbSign
    c^3 a,^1
    \bar "|"
    \positionMark "F Minor" f,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" } aes,^1
    c^3 f^1_\thumbSign aes^3_1 c'^1_2
    f'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } c'^1_2 aes^3_1 f^1_\thumbSign
    c^3 aes,^1
    \bar "|"
    \break
    % line 12
    \clef bass \key c \major
    \positionMark "Diminished" f,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    aes,^1 ces^4 f^1_\thumbSign aes^3_1 ces'^1_2
    f'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } ces'^1_2 aes^3_1
    f^1_\thumbSign ces^4 aes,^1
    \bar "|"
    \positionMark "Augmented" f,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    a,!^1 cis^3 f^1_\thumbSign a!^3_1 cis'^1_2
    f'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } cis'^1_2 a^3_1 f^1_\thumbSign
    cis^3 a,^1
    \bar "|"
    \break
    % line 13
    \clef bass \key c \major
    \positionMark "F-Sharp Major"
    fis,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" } ais,^1 cis^3
    fis^1_\thumbSign ais^3_1 cis'^1_2
    fis'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } cis'^1_2 ais^3_1
    fis^1_\thumbSign cis^3 ais,^1
    \bar "|"
    \positionMark "F-Sharp Minor"
    fis,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" } a,!^1 cis^3 fis^1_\thumbSign
    a!^3_1 cis'^1_2 fis'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } cis'^1_2
    a^3_1 fis^1_\thumbSign cis^3 a,^1
    \bar "|"
    \break
    % line 14
    \clef bass \key c \major
    \positionMark "Diminished" fis,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    a,^1 c!^3 fis^1_\thumbSign a^3_1 c'!^1_2
    fis'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } c'^1_2 a^3_1
    fis^1_\thumbSign c^3 a,^1
    \bar "|"
    \positionMark "Augmented" fis,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    ais,^1 cisis^3 fis^1_\thumbSign ais^3_1 cisis'^1_2
    fis'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } cisis'^1_2 ais^3_1
    fis^1_\thumbSign cisis^3 ais,^1
    \bar "|"
    \break
  }
}
