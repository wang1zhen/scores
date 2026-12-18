\version "2.24.4"
\include "ly/shared/exercise.ily"

% D Major, alternate fingering systems (System 1 above, System 2 below)
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key d \major d,4^1_1 e, fis,^1 g,^2_1 a,^4 b,^1 cis^3_1 d^4 \bar "|"
    e^1 fis^3_1 g^4 a^1 b^2_1 cis'^4 d'^1 e'^2_1 \clef treble \bar "|"
    fis'^4 g'^1_1 a'^2 b'^3_1 cis''^1 d''^2 e''^3_1 fis''^1 \bar "|"
    g''^2_1 a''^3 b''^1_1 cis'''^2 d'''^3 cis''' b'' a''^3^\etcMark_2
    \bar "|"
  }
}
