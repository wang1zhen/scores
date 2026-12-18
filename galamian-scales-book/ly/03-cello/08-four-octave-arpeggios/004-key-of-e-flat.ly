\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p65: Key of E-Flat
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: E-Flat Minor
    \textMark \markup "E-Flat Minor" \time 12/4 \clef bass \key ees \major
    ees,4^1_2 ges,^4_1 bes,^1_4 ees^4_2 ges^1_1 bes^4_3 \clef treble ees'^2_2
    ges'^1_1 bes'^3_3 ees''^1_2 ges''^3_1 bes''^1_2
    \bar "|"
    ees'''^3_3 bes''^1_2 ges''^3_1 ees''^1_2 bes'^3_3 ges'^1_1 \clef bass ees'^2_2
    bes^4_3 ges^1_1 ees^4_2 bes,^1_4 ges,^4_1
    \bar "||"
    \break
    % line 2: E-Flat Major
    \textMark \markup "E-Flat Major" \time 12/4 \clef bass \key ees \major
    ees,4^1_2 g,!^4_1 bes,^1_4 ees^4_2 g!^1_1 bes^4_3 \clef treble ees'^2_2
    g'!^1_1 bes'^3_3 ees''^1_2 g''!^3_1 bes''^1_2
    \bar "|"
    ees'''^3_3 bes''^1_2 g''^3_1 ees''^1_2 bes'^3_3 g'^1_1 \clef bass ees'^2_2
    bes^4_3 g^1_1 ees^4_2 bes,^1_4 g,^4_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key ees \major
    ees,4^1_1 g,^4_1 b,^1_4 ees^4_1 g^1_3 b^4_1 \clef treble ees'^1_3
    g'^4_1 b'^1_3 ees''^3_1 g''^1_3 b''^2_1
    \bar "|"
    ees'''^3_3 b''^2_1 g''^1_3 ees''^3_1 b'^1_3 g'^4_1 \clef bass ees'^1_3
    b^4_1 g^1_3 ees^4_1 b,^1_4 g,^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key ees \major
    ees,4^1 g,^4 c^2 ees^1 g^3 c'^2 \clef treble ees'^1
    g'^3 c''^2 ees''^1 g''^3 c'''^1
    \bar "|"
    ees'''^3 c'''^1 g''^3 ees''^1 c''^2 g'^3 \clef bass ees'^1
    c'^2 g^3 ees^1 c^2 g,^4
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key ees \major
    ees,4^1_1 aes,^4_1 c^1_3 ees^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } aes^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } c'^1_2 \clef treble ees'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    aes'^2_3 c''^1_\thumbSign ees''^3_2 aes''^1_\thumbSign c'''^2_1
    \bar "|"
    ees'''^3_3 c'''^2_1 aes''^1_\thumbSign ees''^3_2 c''^1_\thumbSign aes'^2_3 \clef bass ees'^3_\thumbSign
    c'^1_2 aes^2_\thumbSign ees^4_1 c^1_3 aes,^4_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key ees \major
    ees,4^1_\markup \fontsize #-2 \bold \center-column { "2" "IV" } aes,^4_1 ces^1_3 ees^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } aes^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } ces'^1_2 \clef treble ees'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    aes'^2_3 ces''^1_\thumbSign ees''^3_2 aes''^1_\thumbSign ces'''^2_1
    \bar "|"
    ees'''^3_3 ces'''^2_1 aes''^1_\thumbSign ees''^3_2 ces''^1_\thumbSign aes'^2_3 \clef bass ees'^3_\thumbSign
    ces'^1_2 aes^2_\thumbSign ees^4_1 ces^1_3 aes,^4_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of E
    \textMark \markup "Diminished Seventh of E" \time 16/4 \clef bass \key e \major
    dis,4^1_2 fis,^4_1 a,^1^\markup \fontsize #-2 \bold \center-column { "III" }_4 bis,^4_1 dis^1^\markup \fontsize #-2 \bold \center-column { "II" }_4 fis^4_1 a^1_4 bis^4_\markup \fontsize #-2 \bold \center-column { "1" "I" }
    \clef treble dis'^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 fis'^4_1 a'^1_3 bis'^3_1 dis''^1_3 fis''^3_1 a''^1_3
    bis''^2_1
    \bar "|"
    dis'''^3_3 bis''^2_1 a''^1_3 fis''^3_1 dis''^1_3 bis'^3_1 a'^1_3 fis'^4_1
    \clef bass dis'^1_4 bis^4_1 a^1_4 fis^4_1 dis^1_4 bis,^4_1 a,^1_4
    fis,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of E
    \textMark \markup "Dominant Seventh of E" \time 16/4 \clef bass \key e \major
    dis,4^1_1 fis,^4_4 a,^2_2 b,!^4_4 dis^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } fis^4_4 a^2^\markup \fontsize #-2 \bold \center-column { "II" }_2 b!^4_3
    \clef treble dis'^1^\markup \fontsize #-2 \bold \center-column { "I" }_\markup \fontsize #-2 \bold \center-column { "1" "II" } fis'^4_3 a'^1_2 b'!^2_3 dis''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } fis''^3_3 a''^1_1
    b''!^2_2
    \bar "|"
    dis'''^3_3 b''^2_2 a''^1_1 fis''^3_3 dis''^1_1 b'^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } a'^1_2 fis'^4_3
    \clef bass dis'^1_1 b^4^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "3" "III" } a^2_2 fis^4^\markup \fontsize #-2 \bold \center-column { "III" }_4 dis^1_1 b,^4^\markup \fontsize #-2 \bold \center-column { "IV" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } a,^2_2
    fis,^\markup \fontsize #-2 \bold \center-column { "(3)" "4" }_4
    \bar "||"
  }
}
