\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 9, source PDF p98: triads, bars 1-12
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key c \major
    \positionMark "C Major" c,4^0 e,^1 g,^4 c^1_\thumbSign e^3_1 g^1_2
    c'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } g^1_2 e^3_1 c^1_\thumbSign
    g,^4 e,^1
    \bar "|"
    \positionMark "C Minor" c,4^0 ees,^1 g,^4 c^1_\thumbSign ees^3_1 g^1_2
    c'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } g^1_2 ees^3_1 c^1_\thumbSign
    g,^4 ees,^1
    \bar "|"
    \break
    % line 2
    \clef bass \key c \major
    \positionMark "Diminished" c,4^0 ees,^1 ges,^4 c^1_\thumbSign ees^3_1 ges^1_2
    c'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } ges^1_2 ees^3_1
    c^1_\thumbSign ges,^4 ees,^1
    \bar "|"
    \positionMark "Augmented" c,4^0 e,!^1 gis,^4 c^1_\thumbSign e!^3_1 gis^1_2
    c'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } gis^1_2 e^3_1 c^1_\thumbSign
    gis,^4 e,^1
    \bar "|"
    \break
    % line 3
    \clef bass \key c \major
    \positionMark "D-Flat Major" des,4^1 f,^1 aes,^4 des^1_\thumbSign f^3_1 aes^1_2
    des'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } aes^1_2 f^3_1
    des^1_\thumbSign aes,^4 f,^1
    \bar "|"
    \positionMark "D-Flat Minor" des,4^1 fes,^1 aes,^4 des^1_\thumbSign fes^3_1 aes^1_2
    des'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } aes^1_2 fes^3_1
    des^1_\thumbSign aes,^4 fes,^1
    \bar "|"
    \break
    % line 4
    \clef bass \key c \major
    \positionMark "Diminished" cis,4^1 e,^1 g,^4 cis^1_\thumbSign e^3_1 g^1_2
    cis'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } g^1_2 e^3_1
    cis^1_\thumbSign g,^4 e,^1
    \bar "|"
    \positionMark "Augmented" des,4^1 f,!^1 a,!^4 des^1_\thumbSign f!^3_1 a!^1_2
    des'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } a^1_2 f^3_1
    des^1_\thumbSign a,^4 f,^1
    \bar "|"
    \break
    % line 5
    \clef bass \key c \major
    \positionMark "D Major" d,!4^1 fis,^1 a,^4 d!^1_\thumbSign fis^3_1 a^1_2
    d'!^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } a^1_2 fis^3_1 d^1_\thumbSign
    a,^4 fis,^1
    \bar "|"
    \positionMark "D Minor" d,4^1 f,!^1 a,^4 d^1_\thumbSign f!^3_1 a^1_2
    d'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } a^1_2 f^3_1 d^1_\thumbSign
    a,^4 f,^1
    \bar "|"
    \break
    % line 6
    \clef bass \key c \major
    \positionMark "Diminished" d,4^1 f,^1 aes,^4 d^1_\thumbSign f^3_1 aes^1_2
    d'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } aes^1_2 f^3_1 d^1_\thumbSign
    aes,^4 f,^1
    \bar "|"
    \positionMark "Augmented" d,4^1 fis,^1 ais,^4 d^1_\thumbSign fis^3_1 ais^1_2
    d'^3_\markup \fontsize #-2 \bold \center-column { "3" "(4)" } ais^1_2 fis^3_1
    d^1_\thumbSign ais,^4 fis,^1
    \bar "|"
    \break
  }
}
