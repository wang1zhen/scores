\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p84: bars 29-44
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 15
    \clef bass \key fis \major
    fis,4^1 ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } cis^1 fis^\thumbSign ais^2 cis'^\thumbSign
    fis'^3 cis'^\thumbSign ais^2 fis^\thumbSign cis^1 ais,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "||"
    \key g \major
    g,4^1 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } d^1 g^\thumbSign b^2 d'^\thumbSign
    g'^3 d'^\thumbSign b^2 g^\thumbSign d^1 b,^3
    \bar "|"
    \break
    % line 16
    \clef bass \key g \major
    g,4^1 bes,^3 d^1 g^\thumbSign bes^2 d'^\thumbSign
    g'^3 d'^\thumbSign bes^2 g^\thumbSign d^1 bes,^3
    \bar "|"
    g,4^1 bes,^3 ees^2 g^\thumbSign bes^2 ees'^1
    g'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ees'^1 bes^2 g^\thumbSign ees^2 bes,^3
    \bar "|"
    \break
    % line 17
    \clef bass \key g \major
    g,4^1 b,!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ees^2 g^\thumbSign b!^3_2 ees'^1_1
    g'^4_3 ees'^1_1 b^3_2 g^\thumbSign ees^2 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    g,4^1 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } e!^2 g^\thumbSign b^2 e'!^1
    g'^3 e'^1 b^2 g^\thumbSign e^2 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    \break
    % line 18
    \clef bass \key g \major
    g,4^1 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } f^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } g^\thumbSign b^3_2 f'^2_1
    g'^4_3 f'^2_1 b^3_2 g^\thumbSign f^\markup \fontsize #-2 \bold \center-column { "(3)" "2" } b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    g,4^1 c^\thumbSign e^2 g^\thumbSign c'^3 e'^1
    g'^3 e'^1 c'^3 g^\thumbSign e^2 c^\thumbSign
    \bar "|"
    \break
    % line 19
    \clef bass \key g \major
    g,4^1 c^\thumbSign ees^2 g^\thumbSign c'^3_4 ees'^1_1
    g'^3_4 ees'^1_1 c'^3_4 g^\thumbSign ees^2 c^\thumbSign
    \bar "|"
    g,4^1 c^\thumbSign d^1 g^\thumbSign c'^3 d'^\thumbSign
    g'^3 d'^\thumbSign c'^3 g^\thumbSign d^1 c^\thumbSign
    \bar "|"
    \break
    % line 20
    \clef bass \key g \major
    g,4^1 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } d^1 g^\thumbSign b^2 d'^\thumbSign
    g'^3 d'^\thumbSign b^2 g^\thumbSign d^1 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "||"
    \key aes \major
    aes,4^1 c^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ees^1 aes^\thumbSign c'^2 ees'^\thumbSign
    aes'^3 ees'^\thumbSign c'^2 aes^\thumbSign ees^1 c^3
    \bar "|"
    \break
    % line 21
    \clef bass \key aes \major
    aes,4^1 ces^3 ees^1 aes^\thumbSign ces'^2 ees'^\thumbSign
    aes'^3 ees'^\thumbSign ces'^2 aes^\thumbSign ees^1 ces^3
    \bar "|"
    aes,4^1 ces^3 fes^2 aes^\thumbSign ces'^2 fes'^1
    aes'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } fes'^1 ces'^2 aes^\thumbSign fes^2 ces^3
    \bar "|"
    \break
    % line 22
    \clef bass \key aes \major
    aes,4^1 c!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } fes^2 aes^\thumbSign c'!^3_2 fes'^1_1
    aes'^4_3 fes'^1_1 c'^3_2 aes^\thumbSign fes^2 c^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    aes,4^1 c^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } f!^2 aes^\thumbSign c'^2 f'!^1
    aes'^3 f'^1 c'^2 aes^\thumbSign f^2 c^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
  }
}
