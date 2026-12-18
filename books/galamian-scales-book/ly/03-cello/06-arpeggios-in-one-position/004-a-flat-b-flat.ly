\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p85: bars 45-60
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 23
    \clef bass \key aes \major
    aes,4^1 c^3 ges^2 aes^\thumbSign c'^3_2 ges'^2_1
    aes'^4_3 ges'^2_1 c'^3_2 aes^\thumbSign ges^2 c^3
    \bar "|"
    aes,4^1 des^\thumbSign f^2 aes^\thumbSign des'^3 f'^1
    aes'^3 f'^1 des'^3 aes^\thumbSign f^2 des^\thumbSign
    \bar "|"
    \break
    % line 24
    \clef bass \key aes \major
    aes,4^1 des^\thumbSign fes^2 aes^\thumbSign des'^3_4 fes'^1_1
    aes'^3_4 fes'^1_1 des'^3_4 aes^\thumbSign fes^2 des^\thumbSign
    \bar "|"
    aes,4^1 des^\thumbSign ees^1 aes^\thumbSign des'^3 ees'^\thumbSign
    aes'^3 ees'^\thumbSign des'^3 aes^\thumbSign ees^1 des^\thumbSign
    \bar "|"
    \break
    % line 25
    \clef bass \key aes \major
    aes,4^1 c^3 ees^1 aes^\thumbSign c'^2 ees'^\thumbSign
    aes'^3 ees'^\thumbSign c'^2 aes^\thumbSign ees^1 c^3
    \bar "||"
    \key a \major
    a,4^1 cis^3 e^1 a^\thumbSign cis'^2 e'^\thumbSign
    a'^3 e'^\thumbSign cis'^2 a^\thumbSign e^1 cis^3
    \bar "|"
    \break
    % line 26
    \clef bass \key a \major
    a,4^1 c^3 e^1 a^\thumbSign c'^2 e'^\thumbSign
    a'^3 e'^\thumbSign c'^2 a^\thumbSign e^1 c^3
    \bar "|"
    a,4^1 c^3 f^2 a^\thumbSign c'^2 f'^1
    a'^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } f'^1 c'^2 a^\thumbSign f^2 c^3
    \bar "|"
    \break
    % line 27
    \clef bass \key a \major
    a,4^1 cis!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } f^2 a^\thumbSign cis'!^3_2 f'^1_1
    a'^4_3 f'^1_1 cis'^3_2 a^\thumbSign f^2 cis^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    a,4^1 cis^3 fis!^2 a^\thumbSign cis'^2 fis'!^1
    a'^3 fis'^1 cis'^2 a^\thumbSign fis^2 cis^3
    \bar "|"
    \break
    % line 28
    \clef bass \key a \major
    a,4^1 cis^3 g^2 a^\thumbSign cis'^3_2 g'^2_1
    a'^4_3 g'^2_1 cis'^3_2 a^\thumbSign g^2 cis^3
    \bar "|"
    a,4^1 d^\thumbSign fis^2 a^\thumbSign d'^3 fis'^1
    a'^3 fis'^1 d'^3 a^\thumbSign fis^2 d^\thumbSign
    \bar "|"
    \break
    % line 29
    \clef bass \key a \major
    a,4^1 d^\thumbSign f^2 a^\thumbSign d'^3_4 f'^1_1
    a'^3_4 f'^1_1 d'^3_4 a^\thumbSign f^2 d^\thumbSign
    \bar "|"
    a,4^1 d^\thumbSign e^1 a^\thumbSign d'^3 e'^\thumbSign
    a'^3 e'^\thumbSign d'^3 a^\thumbSign e^1 d^\thumbSign
    \bar "|"
    \break
    % line 30
    \clef bass \key a \major
    a,4^1 cis^3 e^1 a^\thumbSign cis'^2 e'^\thumbSign
    a'^3 e'^\thumbSign cis'^2 a^\thumbSign e^1 cis^3
    \bar "||"
    \key bes \major
    bes,4^1 d^3 f^1 bes^\thumbSign d'^2 f'^\thumbSign
    bes'^3 f'^\thumbSign d'^2 bes^\thumbSign f^1 d^3
    \bar "|"
  }
}
