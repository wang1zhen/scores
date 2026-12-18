\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p64: Key of D
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: D Minor
    \textMark \markup "D Minor" \time 12/4 \clef bass \key d \major
    d,4^1_1 f,^4_1 a,^1_4 d^4_2 f^1_1 a^4_3 \clef treble d'^2_2
    f'^1_1 a'^3_3 d''^1_2 f''^3_1 a''^1_2
    \bar "|"
    d'''^3_3 a''^1_2 f''^3_1 d''^1_2 a'^3_3 f'^1_1 \clef bass d'^2_2
    a^4_3 f^1_1 d^4_2 a,^1_4 f,^4_1
    \bar "||"
    \break
    % line 2: D Major
    \textMark \markup "D Major" \time 12/4 \clef bass \key d \major
    d,4^1_1 fis,!^4_1 a,^1_4 d^4_2 fis!^1_1 a^4_3 \clef treble d'^2_2
    fis'!^1_1 a'^3_3 d''^1_2 fis''!^3_1 a''^1_2
    \bar "|"
    d'''^3_3 a''^1_2 fis''^3_1 d''^1_2 a'^3_3 fis'^1_1 \clef bass d'^2_2
    a^4_3 fis^1_1 d^4_2 a,^1_4 fis,^4_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key d \major
    d,4^1_1 fis,^4_1 ais,^1_4 d^4_1 fis^1_4 ais^4_1 \clef treble d'^1_3
    fis'^4_1 ais'^1_3 d''^3_1 fis''^1_3 ais''^2_1
    \bar "|"
    d'''^3_3 ais''^2_1 fis''^1_3 d''^3_1 ais'^1_3 fis'^4_1 \clef bass d'^1_3
    ais^4_1 fis^1_4 d^4_1 ais,^1_4 fis,^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key d \major
    d,4^1 fis,^4 b,^2 d^1 fis^4 b^2 \clef treble d'^1
    fis'^3 b'^2 d''^1 fis''^3 b''^1
    \bar "|"
    d'''^3 b''^1 fis''^3 d''^1 b'^2 fis'^3 \clef bass d'^1
    b^2 fis^4 d^1 b,^2 fis,^4
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key d \major
    d,4^1_1 g,^4_1 b,^1_4 d^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } g^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } b^1_2 \clef treble d'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    g'^2_3 b'^1_\thumbSign d''^3_2 g''^1_\thumbSign b''^2_1
    \bar "|"
    d'''^3_3 b''^2_1 g''^1_\thumbSign d''^3_2 b'^1_\thumbSign g'^2_3 \clef bass d'^3_\thumbSign
    b^1_2 g^2_\thumbSign d^4_1 b,^1_4 g,^4_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key d \major
    d,4^1_1 g,^4_1 bes,^1_4 d^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } g^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } bes^1_2 \clef treble d'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    g'^2_3 bes'^1_\thumbSign d''^3_2 g''^1_\thumbSign bes''^2_1
    \bar "|"
    d'''^3_3 bes''^2_1 g''^1_\thumbSign d''^3_2 bes'^1_\thumbSign g'^2_3 \clef bass d'^3_\thumbSign
    bes^1_2 g^2_\thumbSign d^4_1 bes,^1_4 g,^4_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of E-Flat
    \textMark \markup "Diminished Seventh of E-Flat" \time 16/4 \clef bass \key ees \major
    d,4^1_1 f,^4_1 aes,^1^\markup \fontsize #-2 \bold \center-column { "III" }_4 b,^4_1 d^1_4 f^4_1 aes^1_4 b^4_1
    \clef treble d'^1_4 f'^4_1 aes'^1_4 b'^3_1 d''^1_3 f''^3_1 aes''^1_3
    b''^2_1
    \bar "|"
    d'''^3_3 b''^2_1 aes''^1_3 f''^3_1 d''^1_3 b'^3_1 aes'^1_4 f'^4_1
    \clef bass d'^1_4 b^4_1 aes^1_4 f^4_1 d^1_4 b,^4_1 aes,^1_4
    f,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of E-Flat
    \textMark \markup "Dominant Seventh of E-Flat" \time 16/4 \clef bass \key ees \major
    d,4^1_1 f,^4_4 aes,^2_2 bes,!^4_4 d^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } f^4_4 aes^2^\markup \fontsize #-2 \bold \center-column { "II" }_2 bes!^4_3
    \clef treble d'^1^\markup \fontsize #-2 \bold \center-column { "I" }_\markup \fontsize #-2 \bold \center-column { "1" "II" } f'^4_3 aes'^1_2 bes'!^2_3 d''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } f''^3_3 aes''^1_1
    bes''!^2_2
    \bar "|"
    d'''^3_3 bes''^2_2 aes''^1_1 f''^3_3 d''^1_1 bes'^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } aes'^1_2 f'^4_3
    \clef bass d'^1_1 bes^4^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "3" "III" } aes^2_2 f^4^\markup \fontsize #-2 \bold \center-column { "III" }_4 d^1_1 bes,^4^\markup \fontsize #-2 \bold \center-column { "IV" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } aes,^2_2
    f,^\markup \fontsize #-2 \bold \center-column { "(3)" "4" }_4
    \bar "||"
  }
}
