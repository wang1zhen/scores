\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 9, source PDF p101: triads, bars 45-48
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 23
    \clef bass \key c \major
    \positionMark "B Major" b,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" } dis^1
    fis^3 b^1_\thumbSign dis'^3_1 fis'^1_2 b'^3_3 fis'^1_2 dis'^3_1 b^1_\thumbSign fis^3 dis^1
    \bar "|"
    \positionMark "B Minor" b,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" } d!^1
    fis^3 b^1_\thumbSign d'!^3_1 fis'^1_2 b'^3_3 fis'^1_2 d'^3_1 b^1_\thumbSign fis^3 d^1
    \bar "|"
    \break
    % line 24
    \clef bass \key c \major
    \positionMark "Diminished" b,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" } d^1
    f!^3 b^1_\thumbSign d'^3_1 f'!^1_2 b'^3_3 f'^1_2 d'^3_1 b^1_\thumbSign f^3 d^1
    \bar "|"
    \positionMark "Augmented" b,4^\markup \fontsize #-2 \bold \center-column { "(4)" "1" }
    dis^1 g^3 b^1_\thumbSign dis'^3_1 g'^1_2 b'^3_3 g'^1_2 dis'^3_1 b^1_\thumbSign g^3 dis^1
    \bar "||"
    \once \override NoteHead.duration-log = #0
    b,4 s4*2
    \bar "|."
  }
}
