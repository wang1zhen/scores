\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p70: Key of A-Flat
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: A-Flat Minor
    \textMark \markup "A-Flat Minor" \time 12/4 \clef bass \key aes \major
    aes,4^4_2 ces^1_1 ees^4_3 aes^2_2 ces'^1_1 ees'^3_3 \clef treble aes'^2_2
    ces''^1_1 ees''^3_3 aes''^1_2 ces'''^3_1 ees'''^1_2
    \bar "|"
    aes'''^3_3 ees'''^1_2 ces'''^3_1 aes''^1_2 ees''^3_3 ces''^1_1 \clef bass aes'^2_2
    ees'^3_3 ces'^1_1 aes^2_2 ees^4_3 ces^1_1
    \bar "||"
    \break
    % line 2: A-Flat Major
    \textMark \markup "A-Flat Major" \time 12/4 \clef bass \key aes \major
    aes,4^4_2 c!^1_1 ees^4_3 aes^2_2 c'!^1_1 ees'^3_3 \clef treble aes'^2_2
    c''!^1_1 ees''^3_3 aes''^1_2 c'''!^3_1 ees'''^1_2
    \bar "|"
    aes'''^3_3 ees'''^1_2 c'''^3_1 aes''^1_2 ees''^3_3 c''^1_1 \clef bass aes'^2_2
    ees'^3_3 c'^1_1 aes^2_2 ees^4_3 c^1_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key aes \major
    aes,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_4 c^4_1 e^1^\markup \fontsize #-2 \bold \center-column { "II" }_4 aes^4_1 c'^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 e'^4_1 \clef treble aes'^1_4
    c''^3_1 e''^1_3 aes''^3_1 c'''^1_3 e'''^2_1
    \bar "|"
    aes'''^3_3 e'''^2_1 c'''^1_3 aes''^3_1 e''^1_3 c''^3_1 \clef bass aes'^1_4
    e'^4_1 c'^1_4 aes^4_1 e^1_4 c^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key aes \major
    aes,4^1_\markup \fontsize #-2 \bold \center-column { "IV" } c^3 f^2_\markup \fontsize #-2 \bold \center-column { "III" } aes^1 c'^3_\markup \fontsize #-2 \bold \center-column { "II" } f'^2 \clef treble aes'^1
    c''^3 f''^2_\markup \fontsize #-2 \bold \center-column { "I" } aes''^1 c'''^3 f'''^1
    \bar "|"
    aes'''^2 f'''^1 c'''^3 aes''^1 f''^2 c''^3 \clef bass aes'^1
    f'^2 c'^3 aes^1 f^2 c^3
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key aes \major
    aes,4^4_\markup \fontsize #-2 \bold \center-column { "1" "IV" } des^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 f^1_3 aes^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } des'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } f'^1_2 \clef treble aes'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    des''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 f''^1_\thumbSign aes''^3_2 des'''^1_\thumbSign f'''^2_1
    \bar "|"
    aes'''^3_2 f'''^2_1 des'''^1_\thumbSign aes''^3_2 f''^1_\thumbSign des''^2_3 \clef bass aes'^3_\thumbSign
    f'^1_2 des'^2_\thumbSign aes^3_1 f^1_3 des^2_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key aes \major
    aes,4^4_\markup \fontsize #-2 \bold \center-column { "1" "IV" } des^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 fes^1_3 aes^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } des'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } fes'^1_2 \clef treble aes'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    des''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 fes''^1_\thumbSign aes''^3_2 des'''^1_\thumbSign fes'''^2_1
    \bar "|"
    aes'''^3_3 fes'''^2_1 des'''^1_\thumbSign aes''^3_2 fes''^1_\thumbSign des''^2_3 \clef bass aes'^3_\thumbSign
    fes'^1_2 des'^2_\thumbSign aes^3_1 fes^1_3 des^2_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of A
    \textMark \markup "Diminished Seventh of A" \time 16/4 \clef bass \key a \major
    gis,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } b,^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } d^1_4 eis^4_\markup \fontsize #-2 \bold \center-column { "1" "II" } gis^1^\markup \fontsize #-2 \bold \center-column { "II" }_4 b^4_\markup \fontsize #-2 \bold \center-column { "1" "I" } d'^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 eis'^4_1
    \clef treble gis'^1_4 b'^3_1 d''^1_3 eis''^3_1 gis''^1_3 b''^3_1 d'''^1_3
    eis'''^2_1
    \bar "|"
    gis'''^3_2 eis'''^2_1 d'''^1_3 b''^3_1 gis''^1_3 eis''^3_1 d''^1_3 b'^3_1
    \clef bass gis'^1_4 eis'^4_1 d'^1_4 b^4_1 gis^1_4 eis^4_1 d^1_4
    b,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of A
    \textMark \markup "Dominant Seventh of A" \time 16/4 \clef bass \key a \major
    gis,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "IV" } b,^4_4 d^2_2 e!^4_3 gis^1^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } b^4_3 d'^1^\markup \fontsize #-2 \bold \center-column { "I" }_2 e'!^3_3
    \clef treble gis'^1_\markup \fontsize #-2 \bold \center-column { "1" "II" } b'^3_3 d''^1_2 e''!^2_3 gis''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } b''^3_3 d'''^1_1
    e'''!^2_2
    \bar "|"
    gis'''^3_3 e'''^2_2 d'''^1_1 b''^3_3 gis''^1_1 e''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } d''^1_2 b'^3_3
    \clef bass gis'^1_1 e'^3_\markup \fontsize #-2 \bold \center-column { "3" "III" } d'^1_2 b^4^\markup \fontsize #-2 \bold \center-column { "II" }_3 gis^1_1 e^4^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } d^2_2
    b,^\markup \fontsize #-2 \bold \center-column { "(1)" "4" }_4
    \bar "||"
  }
}
