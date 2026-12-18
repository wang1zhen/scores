\version "2.24.4"
\include "ly/shared/exercise.ily"

% E Harmonic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key e \minor e,4^\markup \fontsize #-3 \bold \center-column { \groupFinger "(2" "1" } fis,^\markup \fontsize #-3 \bold \center-column { "4" "3" } g,^\markup \fontsize #-3 \bold \center-column { \groupFinger "0)" "4" } a,^1_1 b, c dis^1_\markup \fontsize #-3 \bold \center-column { "1" "II" } e \bar "|"
    fis_1 g^1_2 a_4 b_1 c'^1_2 dis'^3_1 e'^4 fis'^1_1 \clef treble \bar "|"
    g'_2 a'^1_3 b'_1 c''^1_2 dis''^2_1 e''^3 fis''^1_1 g'' \bar "|"
    a''^1 b''_1 c'''^1 dis'''_1 e'''^3_2 dis''' c'''_2 b''^2
    \break
    % line 2
    \clef treble \key e \minor a''4_3 g''^2 fis'' e''^3_2 dis'' c''_2 b'^2 a'_3 \clef bass \bar "|"
    g'^2 fis' e'^4_2 dis'^3 c'^1_2 b^4_1 a_4 g \bar "|"
    fis^4 e_2 dis^1 c^4 b, a, g,^\markup \fontsize #-3 \bold \center-column { \groupFinger "(0" "4" } fis,^\markup \fontsize #-3 \bold \center-column { \groupFinger "4)" "3" }
    \bar "||"
  }
}
