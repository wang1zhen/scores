\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 6, source PDF p89: bars 109-124
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    % line 55
    \clef tenor \key d \major
    d4^1 fis^3 a^1 d'^\thumbSign fis'^2 a'^\thumbSign
    d''^3 a'^\thumbSign fis'^2 d'^\thumbSign a^1 fis^3
    \bar "||"
    \key ees \major
    ees4^1 g^3 bes^1 ees'^\thumbSign g'^2 bes'^\thumbSign
    ees''^3 bes'^\thumbSign g'^2 ees'^\thumbSign bes^1 g^3
    \bar "|"
    \break
    % line 56
    \clef tenor \key ees \major
    ees4^1 ges^3 bes^1 ees'^\thumbSign ges'^2 bes'^\thumbSign
    ees''^3 bes'^\thumbSign ges'^2 ees'^\thumbSign bes^1 ges^3
    \bar "|"
    ees4^1 ges^3 ces'^2 ees'^\thumbSign ges'^2 ces''^1
    ees''^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ces''^1 ges'^2 ees'^\thumbSign ces'^2 ges^3
    \bar "|"
    \break
    % line 57
    \clef tenor \key ees \major
    ees4^1 g!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } ces'^2 ees'^\thumbSign g'!^3_2 ces''^1_1
    ees''^4_3 ces''^1_1 g'^3_2 ees'^\thumbSign ces'^2 g^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    ees4^1 g^3 c'!^2 ees'^\thumbSign g'^2 c''!^1
    ees''^3 c''^1 g'^2 ees'^\thumbSign c'^2 g^3
    \bar "|"
    \break
    % line 58
    \clef tenor \key ees \major
    ees4^1 g^3 des'^2 ees'^\thumbSign g'^3_2 des''^2_1
    ees''^4_3 des''^2_1 g'^3_2 ees'^\thumbSign des'^2 g^3
    \bar "|"
    ees4^1 aes^\thumbSign c'^2 ees'^\thumbSign aes'^3 c''^1
    ees''^3 c''^1 aes'^3 ees'^\thumbSign c'^2 aes^\thumbSign
    \bar "|"
    \break
    % line 59
    \clef tenor \key ees \major
    ees4^1 aes^\thumbSign ces'^2 ees'^\thumbSign aes'^3_4 ces''^1_1
    ees''^3_4 ces''^1_1 aes'^3_4 ees'^\thumbSign ces'^2 aes^\thumbSign
    \bar "|"
    ees4^1 aes^\thumbSign bes^1 ees'^\thumbSign aes'^3 bes'^\thumbSign
    ees''^3 bes'^\thumbSign aes'^3 ees'^\thumbSign bes^1 aes^\thumbSign
    \bar "|"
    \break
    % line 60
    \clef tenor \key ees \major
    ees4^1 g^3 bes^1 ees'^\thumbSign g'^2 bes'^\thumbSign
    ees''^3 bes'^\thumbSign g'^2 ees'^\thumbSign bes^1 g^3
    \bar "||"
    \key e \major
    e4^1 gis^3 b^1 e'^\thumbSign gis'^2 b'^\thumbSign
    e''^3 b'^\thumbSign gis'^2 e'^\thumbSign b^1 gis^3
    \bar "|"
    \break
    % line 61
    \clef tenor \key e \major
    e4^1 g^3 b^1 e'^\thumbSign g'^2 b'^\thumbSign
    e''^3 b'^\thumbSign g'^2 e'^\thumbSign b^1 g^3
    \bar "|"
    e4^1 g^3 c'^2 e'^\thumbSign g'^2 c''^1
    e''^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } c''^1 g'^2 e'^\thumbSign c'^2 g^3
    \bar "|"
    \break
    % line 62
    \clef tenor \key e \major
    e4^1 gis!^\markup \fontsize #-2 \bold \center-column { "(4)" "3" } c'^2 e'^\thumbSign gis'!^3_2 c''^1_1
    e''^4_3 c''^1_1 gis'^3_2 e'^\thumbSign c'^2 gis^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }
    \bar "|"
    e4^1 gis^3 cis'!^2 e'^\thumbSign gis'^2 cis''!^1
    e''^3 cis''^1 gis'^2 e'^\thumbSign cis'^2 gis^3
    \bar "|"
  }
}
