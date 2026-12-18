\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p66: Key of E
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: E Minor
    \textMark \markup "E Minor" \time 12/4 \clef bass \key e \major
    e,4^1_2 g,^4_1 b,^1_4 e^4_2 g^1_1 b^4_3 \clef treble e'^2_2
    g'^1_1 b'^3_3 e''^1_2 g''^3_1 b''^1_2
    \bar "|"
    e'''^3_3 b''^1_2 g''^3_1 e''^1_2 b'^3_3 g'^1_1 \clef bass e'^2_2
    b^4_3 g^1_1 e^4_2 b,^1_4 g,^4_1
    \bar "||"
    \break
    % line 2: E Major
    \textMark \markup "E Major" \time 12/4 \clef bass \key e \major
    e,4^1_2 gis,!^4_1 b,^1_4 e^4_2 gis!^1_1 b^4_3 \clef treble e'^2_2
    gis'!^1_1 b'^3_3 e''^1_2 gis''!^3_1 b''^1_2
    \bar "|"
    e'''^3_3 b''^1_2 gis''^3_1 e''^1_2 b'^3_3 gis'^1_1 \clef bass e'^2_2
    b^4_3 gis^1_1 e^4_2 b,^1_4 gis,^4_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key e \major
    e,4^1_1 gis,^4_1 bis,^1_3 e^4_1 gis^1_3 bis^4_1 \clef treble e'^1_3
    gis'^4_1 bis'^1_3 e''^3_1 gis''^1_3 bis''^2_1
    \bar "|"
    e'''^3_3 bis''^2_1 gis''^1_3 e''^3_1 bis'^1_3 gis'^4_1 \clef bass e'^1_3
    bis^4_1 gis^1_3 e^4_1 bis,^1_3 gis,^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key e \major
    e,4^1 gis,^4 cis^2 e^1 gis^3 cis'^2 \clef treble e'^1
    gis'^3 cis''^2 e''^1 gis''^3 cis'''^1
    \bar "|"
    e'''^3 cis'''^1 gis''^3 e''^1 cis''^2 gis'^3 \clef bass e'^1
    cis'^2 gis^3 e^1 cis^2 gis,^4
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key e \major
    e,4^1_\markup \fontsize #-2 \bold \center-column { "1" "IV" } a,^4_1 cis^1_3 e^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } a^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } cis'^1_2 \clef treble e'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    a'^2_3 cis''^1_\thumbSign e''^3_2 a''^1_\thumbSign cis'''^2_1
    \bar "|"
    e'''^3_3 cis'''^2_1 a''^1_\thumbSign e''^3_2 cis''^1_\thumbSign a'^2_3 \clef bass e'^3_\thumbSign
    cis'^1_2 a^2_\thumbSign e^4_1 cis^1_3 a,^4_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key e \major
    e,4^1_\markup \fontsize #-2 \bold \center-column { "2" "IV" } a,^4_1 c^1_3 e^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } a^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } c'^1_2 \clef treble e'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    a'^2_3 c''^1_\thumbSign e''^3_2 a''^1_\thumbSign c'''^2_1
    \bar "|"
    e'''^3_3 c'''^2_1 a''^1_\thumbSign e''^3_2 c''^1_\thumbSign a'^2_3 \clef bass e'^3_\thumbSign
    c'^1_2 a^2_\thumbSign e^4_1 c^1_3 a,^4_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of F
    \textMark \markup "Diminished Seventh of F" \time 16/4 \clef bass \key f \major
    e,4^1_3 g,^4_1 bes,^1_4 cis^4_1 e^1_4 g^4_1 bes^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 cis'^4_1
    \clef treble e'^1_4 g'^4_1 bes'^1_3 cis''^3_1 e''^1_3 g''^3_1 bes''^1_3
    cis'''^2_1
    \bar "|"
    e'''^3_3 cis'''^2_1 bes''^1_3 g''^3_1 e''^1_3 cis''^3_1 bes'^1_3 g'^4_1
    \clef bass e'^1_4 cis'^4_1 bes^1_4 g^4_1 e^1_4 cis^4_1 bes,^1_4
    g,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of F
    \textMark \markup "Dominant Seventh of F" \time 16/4 \clef bass \key f \major
    e,4^1_1 g,^4_4 bes,^2^\markup \fontsize #-2 \bold \center-column { "III" }_2 c!^4_3 e^1^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } g^4_3 bes^2_2 c'!^4_3
    \clef treble e'^1^\markup \fontsize #-2 \bold \center-column { "I" }_\markup \fontsize #-2 \bold \center-column { "1" "II" } g'^4_3 bes'^1_2 c''!^2_3 e''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } g''^3_3 bes''^1_1
    c'''!^2_2
    \bar "|"
    e'''^3_3 c'''^2_2 bes''^1_1 g''^3_3 e''^1_1 c''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } bes'^1_2 g'^4_3
    \clef bass e'^1_1 c'^4^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "3" "III" } bes^2_2 g^4_3 e^1_1 c^4^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } bes,^2_2
    g,^\markup \fontsize #-2 \bold \center-column { "(0)" "4" }_4
    \bar "||"
  }
}
