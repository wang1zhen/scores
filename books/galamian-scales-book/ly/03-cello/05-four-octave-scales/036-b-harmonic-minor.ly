\version "2.24.4"
\include "ly/shared/exercise.ily"

% B Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key b \minor b,4^1 cis d e^1 fis g ais^1_\markup \fontsize #-3 \bold \center-column { "1" "I" } b \bar "|"
    cis'^4_1 d'^1_2 e'^2 fis'^4_1 \clef treble g'^1_2 ais'^2_1 b'^3 cis''^1_1 \bar "|"
    d'' e''^1 fis''_1 g''^1 ais''_1 b'' cis'''^1_1 d''' \bar "|"
    e'''^1 fis'''_1 g'''^1 ais'''_1 b'''^3_2 ais''' g'''_2 fis'''^2
    \break
    % line 2
    \clef treble \key b \minor e'''4_3 d'''^2 cis''' b''^3_2 ais'' g''_2 fis''^2 e''_3 \bar "|"
    d''^2 cis'' b'^3_2 ais'^2 g'^1_2 fis'^4_1 e'_4 d' \clef bass \bar "|"
    cis'^4 b_2 ais g^4_\markup \fontsize #-3 \bold \center-column { "4" "II" } fis e d^4 cis
    \bar "||"
  }
}
