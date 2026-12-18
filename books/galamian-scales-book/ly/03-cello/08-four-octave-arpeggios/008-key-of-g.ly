\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p69: Key of G
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: G Minor
    \textMark \markup "G Minor" \time 12/4 \clef bass \key g \major
    g,4^4_2 bes,^1_1 d^4_3 g^2_2 bes^1_1 d'^3_3 \clef treble g'^2_2
    bes'^1_1 d''^3_3 g''^1_2 bes''^3_1 d'''^1_2
    \bar "|"
    g'''^3_3 d'''^1_2 bes''^3_1 g''^1_2 d''^3_3 bes'^1_1 \clef bass g'^2_2
    d'^3_3 bes^1_1 g^2_2 d^4_3 bes,^1_1
    \bar "||"
    \break
    % line 2: G Major
    \textMark \markup "G Major" \time 12/4 \clef bass \key g \major
    g,4^4_2 b,!^1_1 d^4_3 g^2_2 b!^1_1 d'^3_3 \clef treble g'^2_2
    b'!^1_1 d''^3_3 g''^1_2 b''!^3_1 d'''^1_2
    \bar "|"
    g'''^3_3 d'''^1_2 b''^3_1 g''^1_2 d''^3_3 b'^1_1 \clef bass g'^2_2
    d'^3_3 b^1_1 g^2_2 d^4_3 b,^1_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key g \major
    g,4^1_4 b,^4_1 dis^1_4 g^3_1 b^1_4 dis'^3_1 \clef treble g'^1_4
    b'^3_1 dis''^1_3 g''^3_1 b''^1_3 dis'''^2_1
    \bar "|"
    g'''^3_3 dis'''^2_1 b''^1_3 g''^3_1 dis''^1_3 b'^3_1 \clef bass g'^1_4
    dis'^3_1 b^1_4 g^3_1 dis^1_4 b,^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key g \major
    g,4^1 b,^4 e^2 g^1 b^3 e'^2 \clef treble g'^1
    b'^3 e''^2 g''^1 b''^3 e'''^1
    \bar "|"
    g'''^3 e'''^1 b''^3 g''^1 e''^2 b'^3 \clef bass g'^1
    e'^2 b^3 g^1 e^2 b,^4
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key g \major
    g,4^4_\markup \fontsize #-2 \bold \center-column { "1" "IV" } c^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 e^1_3 g^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } c'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } e'^1_2 \clef treble g'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    c''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 e''^1_\thumbSign g''^3_2 c'''^1_\thumbSign e'''^2_1
    \bar "|"
    g'''^3_3 e'''^2_1 c'''^1_\thumbSign g''^3_2 e''^1_\thumbSign c''^2_3 \clef bass g'^3_\thumbSign
    e'^1_2 c'^2_\thumbSign g^3_1 e^1_3 c^2_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key g \major
    g,4^4_\markup \fontsize #-2 \bold \center-column { "1" "IV" } c^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 ees^1_3 g^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } c'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } ees'^1_2 \clef treble g'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    c''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 ees''^1_\thumbSign g''^3_2 c'''^1_\thumbSign ees'''^2_1
    \bar "|"
    g'''^3_3 ees'''^2_1 c'''^1_\thumbSign g''^3_2 ees''^1_\thumbSign c''^2_3 \clef bass g'^3_\thumbSign
    ees'^1_2 c'^2_\thumbSign g^3_1 ees^1_3 c^\markup \fontsize #-2 \bold \center-column { "(3)" "2" }_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of A-Flat
    \textMark \markup "Diminished Seventh of A-Flat" \time 16/4 \clef bass \key aes \major
    g,4^1_4 bes,^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } des^1_4 e^4_\markup \fontsize #-2 \bold \center-column { "1" "II" } g^1_4 bes^4_\markup \fontsize #-2 \bold \center-column { "1" "I" } des'^1_4 e'^4_1
    \clef treble g'^1_4 bes'^3_1 des''^1_3 e''^3_1 g''^1_3 bes''^3_1 des'''^1_3
    e'''^2_1
    \bar "|"
    g'''^3_3 e'''^2_1 des'''^1_3 bes''^3_1 g''^1_3 e''^3_1 des''^1_3 bes'^3_1
    \clef bass g'^1_4 e'^4_1 des'^1_4 bes^4_1 g^1_4 e^4_1 des^1_4
    bes,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of A-Flat
    \textMark \markup "Dominant Seventh of A-Flat" \time 16/4 \clef bass \key aes \major
    g,4^1_\markup \fontsize #-2 \bold \center-column { "1" "IV" } bes,^4_4 des^2^\markup \fontsize #-2 \bold \center-column { "III" }_2 ees!^4_3 g^1^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } bes^4_3 des'^1^\markup \fontsize #-2 \bold \center-column { "I" }_2 ees'!^3_3
    \clef treble g'^1_\markup \fontsize #-2 \bold \center-column { "1" "II" } bes'^3_3 des''^1_2 ees''!^2_3 g''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } bes''^3_3 des'''^1_1
    ees'''!^2_2
    \bar "|"
    g'''^3_3 ees'''^2_2 des'''^1_1 bes''^3_3 g''^1_1 ees''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } des''^1_2 bes'^3_3
    \clef bass g'^1_1 ees'^3_\markup \fontsize #-2 \bold \center-column { "3" "III" } des'^1_2 bes^4^\markup \fontsize #-2 \bold \center-column { "II" }_3 g^1_1 ees^4^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } des^2_2
    bes,^\markup \fontsize #-2 \bold \center-column { "(1)" "4" }_4
    \bar "||"
  }
}
