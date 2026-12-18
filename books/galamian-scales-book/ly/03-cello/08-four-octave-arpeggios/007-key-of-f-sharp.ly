\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p68: Key of F-Sharp
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: F-Sharp Minor
    \textMark \markup "F-Sharp Minor" \time 12/4 \clef bass \key fis \major
    fis,4^4_2 a,^1_1 cis^4_3 fis^2_2 a^1_1 cis'^4_3 \clef treble fis'^2_2
    a'^1_1 cis''^3_3 fis''^1_2 a''^3_1 cis'''^1_2
    \bar "|"
    fis'''^3_3 cis'''^1_2 a''^3_1 fis''^1_2 cis''^3_3 a'^1_1 \clef bass fis'^2_2
    cis'^4_3 a^1_1 fis^2_2 cis^4_3 a,^1_1
    \bar "||"
    \break
    % line 2: F-Sharp Major
    \textMark \markup "F-Sharp Major" \time 12/4 \clef bass \key fis \major
    fis,4^4_2 ais,!^1_1 cis^4_3 fis^2_2 ais!^1_1 cis'^4_3 \clef treble fis'^2_2
    ais'!^1_1 cis''^3_3 fis''^1_2 ais''!^3_1 cis'''^1_2
    \bar "|"
    fis'''^3_3 cis'''^1_2 ais''^3_1 fis''^1_2 cis''^3_3 ais'^1_1 \clef bass fis'^2_2
    cis'^4_3 ais^1_1 fis^2_2 cis^4_3 ais,^1_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key fis \major
    fis,4^1_4 ais,^4_1 cisis^1_4 fis^4_1 ais^1_4 cisis'^3_1 \clef treble fis'^1_4
    ais'^3_1 cisis''^1_3 fis''^3_1 ais''^1_3 cisis'''^2_1
    \bar "|"
    fis'''^3_3 cisis'''^2_1 ais''^1_3 fis''^3_1 cisis''^1_3 ais'^3_1 \clef bass fis'^1_4
    cisis'^3_1 ais^1_4 fis^4_1 cisis^1_4 ais,^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key fis \major
    fis,4^1 ais,^4 dis^2 fis^1 ais^3 dis'^2 \clef treble fis'^1
    ais'^3 dis''^2 fis''^1 ais''^3 dis'''^1
    \bar "|"
    fis'''^3 dis'''^1 ais''^3 fis''^1 dis''^2 ais'^3 \clef bass fis'^1
    dis'^2 ais^3 fis^1 dis^2 ais,^4
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key fis \major
    fis,4^4_\markup \fontsize #-2 \bold \center-column { "1" "IV" } b,^2_1 dis^1_3 fis^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } b^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } dis'^1_2 \clef treble fis'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    b'^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 dis''^1_\thumbSign fis''^3_2 b''^1_\thumbSign dis'''^2_1
    \bar "|"
    fis'''^3_3 dis'''^2_1 b''^1_\thumbSign fis''^3_2 dis''^1_\thumbSign b'^2_3 \clef bass fis'^3_\thumbSign
    dis'^1_2 b^2_\thumbSign fis^4_1 dis^1_3 b,^2_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key fis \major
    fis,4^4_\markup \fontsize #-2 \bold \center-column { "1" "IV" } b,^2_1 d^1_3 fis^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } b^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } d'^1_2 \clef treble fis'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    b'^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 d''^1_\thumbSign fis''^3_2 b''^1_\thumbSign d'''^2_1
    \bar "|"
    fis'''^3_3 d'''^2_1 b''^1_\thumbSign fis''^3_2 d''^1_\thumbSign b'^2_3 \clef bass fis'^3_\thumbSign
    d'^1_2 b^2_\thumbSign fis^4_1 d^1_3 b,^\markup \fontsize #-2 \bold \center-column { "(4)" "2" }_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of G
    \textMark \markup "Diminished Seventh of G" \time 16/4 \clef bass \key g \major
    fis,4^1_4 a,^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } c^1_4 dis^4_\markup \fontsize #-2 \bold \center-column { "1" "II" } fis^1_4 a^4_1 c'^1_4 dis'^4_\markup \fontsize #-2 \bold \center-column { "1" "I" }
    \clef treble fis'^1_4 a'^3_1 c''^1_3 dis''^3_1 fis''^1_3 a''^3_1 c'''^1_3
    dis'''^2_1
    \bar "|"
    fis'''^3_3 dis'''^2_1 c'''^1_3 a''^3_1 fis''^1_3 dis''^3_1 c''^1_3 a'^3_1
    \clef bass fis'^1_4 dis'^4_1 c'^1_4 a^4_1 fis^1_4 dis^4_1 c^1_4
    a,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of G
    \textMark \markup "Dominant Seventh of G" \time 16/4 \clef bass \key g \major
    fis,4^1_\markup \fontsize #-2 \bold \center-column { "1" "IV" } a,^4_4 c^2^\markup \fontsize #-2 \bold \center-column { "III" }_2 d!^4_3 fis^1^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } a^4_3 c'^1^\markup \fontsize #-2 \bold \center-column { "I" }_2 d'!^3_3
    \clef treble fis'^1_\markup \fontsize #-2 \bold \center-column { "1" "II" } a'^3_3 c''^1_2 d''!^2_3 fis''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } a''^3_3 c'''^1_1
    d'''!^2_2
    \bar "|"
    fis'''^3_3 d'''^2_2 c'''^1_1 a''^3_3 fis''^1_1 d''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } c''^1_2 a'^3_3
    \clef bass fis'^1_1 d'^3_\markup \fontsize #-2 \bold \center-column { "3" "III" } c'^1_2 a^4^\markup \fontsize #-2 \bold \center-column { "II" }_3 fis^1_1 d^4^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } c^2_2
    a,^\markup \fontsize #-2 \bold \center-column { "(1)" "4" }_4
    \bar "||"
  }
}
