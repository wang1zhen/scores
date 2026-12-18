\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p62: Key of C
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: C Minor
    \textMark \markup "C Minor" \time 12/4 \clef bass \key c \major
    c,4^0_0 ees,^2_1 g,^0_4 c^4_2 ees^1_1 g^4_3 \clef treble c'^2_2
    ees'^1_1 g'^4_3 c''^1^\thumbSign_\markup \fingerRows "2" "2" ees''^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" g''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2"
    \bar "|"
    c'''^3^\markup \fontsize #-2 \bold \center-column { "3" }_\markup \fingerRows "3" "4" g''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2" ees''^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" c''^1^\thumbSign_\markup \fingerRows "2" "2" g'^4_3 ees'^1_1 \clef bass c'^2_2
    g^4_3 ees^1_1 c^4_2 g,^0_4 ees,^2_1
    \bar "||"
    \break
    % line 2: C Major
    \textMark \markup "C Major" \time 12/4 \clef bass \key c \major
    c,4^0_0 e,!^3_1 g,^0_4 c^4_2 e!^1_1 g^4_3 \clef treble c'^2_2
    e'!^1_1 g'^4_3 c''^1^\thumbSign_\markup \fingerRows "2" "2" e''!^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" g''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2"
    \bar "|"
    c'''^3^\markup \fontsize #-2 \bold \center-column { "3" }_\markup \fingerRows "3" "4" g''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2" e''^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" c''^1^\thumbSign_\markup \fingerRows "2" "2" g'^4_3 e'^1_1 \clef bass c'^2_2
    g^4_3 e^1_1 c^4_2 g,^0_4 e,^3_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key c \major
    c,4^0_0 e,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }_1 gis,^1_4 c^4_1 e^1_4 gis^4_1 \clef treble c'^1_4
    e'^4_1 gis'^1_4 c''^3_1 e''^1_3 gis''^2_1
    \bar "|"
    c'''^3_3 gis''^2_1 e''^1_3 c''^3_1 gis'^1_4 e'^4_1 \clef bass c'^1_4
    gis^4_1 e^1_4 c^4_1 gis,^1_4 e,^\markup \fontsize #-2 \bold \center-column { "(4)" "3" }_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key c \major
    c,4^0 e,^3 a,^1 c^1 e^4 a^2 \clef treble c'^1
    e'^3 a'^2 c''^1 e''^3 a''^1
    \bar "|"
    c'''^3 a''^1 e''^3 c''^1 a'^2 e'^3 \clef bass c'^1
    a^2 e^4 c^1 a,^1 e,^3
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key c \major
    c,4^0_\markup \fontsize #-2 \bold \center-column { "0" "IV" } f,^4_1 a,^1_4 c^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } f^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } a^1_2 \clef treble c'^4_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    f'^2_3 a'^1_\thumbSign c''^3_2 f''^1_\thumbSign a''^2_1
    \bar "|"
    c'''^3_3 a''^2_1 f''^1_\thumbSign c''^3_2 a'^1_\thumbSign f'^2_3 \clef bass c'^4_\thumbSign
    a^1_2 f^2_\thumbSign c^4_1 a,^1_4 f,^4_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key c \major
    c,4^0_\markup \fontsize #-2 \bold \center-column { "0" "IV" } f,^4_1 aes,^1_4 c^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } f^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } aes^1_2 \clef treble c'^4_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    f'^2_3 aes'^1_\thumbSign c''^3_2 f''^1_\thumbSign aes''^2_1
    \bar "|"
    c'''^3_3 aes''^2_1 f''^1_\thumbSign c''^3_2 aes'^1_\thumbSign f'^2_3 \clef bass c'^4_\thumbSign
    aes^1_2 f^2_\thumbSign c^4_1 aes,^1_4 f,^4_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of D-Flat
    \textMark \markup "Diminished Seventh of D-Flat" \time 16/4 \clef bass \key des \major
    c,4^0_0 ees,^2_1 ges,^1_4 a,^4_1 c^1_4 ees^4_1 ges^1_4 a^4_1
    \clef treble c'^1_4 ees'^4_1 ges'^1_4 a'^3_1 c''^1_3 ees''^3_1 ges''^1_3
    a''^2_1
    \bar "|"
    c'''^3_3 a''^2_1 ges''^1_3 ees''^3_1 c''^1_3 a'^3_1 ges'^1_4 ees'^4_1
    \clef bass c'^1_4 a^4_1 ges^1_4 ees^4_1 c^1_4 a,^4_1 ges,^1_4
    ees,^2_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of D-Flat
    \textMark \markup "Dominant Seventh of D-Flat" \time 16/4 \clef bass \key des \major
    c,4^0_\markup \fontsize #-2 \bold \center-column { "0" "IV" } ees,^2_2 ges,^2_2 aes,!^4_4 c^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } ees^4_4 ges^2^\markup \fontsize #-2 \bold \center-column { "II" }_2 aes!^4_3
    \clef treble c'^1^\markup \fontsize #-2 \bold \center-column { "I" }_\markup \fontsize #-2 \bold \center-column { "1" "II" } ees'^4_3 ges'^1_2 aes'!^2_3 c''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } ees''^3_3 ges''^1_1
    aes''!^2_2
    \bar "|"
    c'''^3_3 aes''^2_2 ges''^1_1 ees''^3_3 c''^1_1 aes'^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } ges'^1_2 ees'^4_3
    \clef bass c'^1_1 aes^4^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "3" "III" } ges^2_2 ees^4^\markup \fontsize #-2 \bold \center-column { "III" }_4 c^1_1 aes,^4^\markup \fontsize #-2 \bold \center-column { "IV" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } ges,^2_2
    ees,^\markup \fontsize #-2 \bold \center-column { "(3)" "2" }_2
    \bar "||"
  }
}
