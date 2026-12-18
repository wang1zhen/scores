\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p67: Key of F
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: F Minor
    \textMark \markup "F Minor" \time 12/4 \clef bass \key f \major
    f,4^4_2 aes,^1_1 c^4_3 f^2_2 aes^1_1 c'^4_3 \clef treble f'^2_2
    aes'^1_1 c''^3_3 f''^1_2 aes''^3_1 c'''^1_2
    \bar "|"
    f'''^3_3 c'''^1_2 aes''^3_1 f''^1_2 c''^3_3 aes'^1_1 \clef bass f'^2_2
    c'^4_3 aes^1_1 f^2_2 c^4_3 aes,^1_1
    \bar "||"
    \break
    % line 2: F Major
    \textMark \markup "F Major" \time 12/4 \clef bass \key f \major
    f,4^4_2 a,!^1_1 c^4_3 f^2_2 a!^1_1 c'^4_3 \clef treble f'^2_2
    a'!^1_1 c''^3_3 f''^1_2 a''!^3_1 c'''^1_2
    \bar "|"
    f'''^3_3 c'''^1_2 a''^3_1 f''^1_2 c''^3_3 a'^1_1 \clef bass f'^2_2
    c'^4_3 a^1_1 f^2_2 c^4_3 a,^1_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key f \major
    f,4^1_4 a,^4_1 cis^1_4 f^4_1 a^1_4 cis'^4_1 \clef treble f'^1_4
    a'^3_1 cis''^1_3 f''^3_1 a''^1_3 cis'''^2_1
    \bar "|"
    f'''^3_3 cis'''^2_1 a''^1_3 f''^3_1 cis''^1_3 a'^3_1 \clef bass f'^1_4
    cis'^4_1 a^1_4 f^4_1 cis^1_4 a,^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key f \major
    f,4^1 a,^4 d^2 f^1 a^3 d'^2 \clef treble f'^1
    a'^3 d''^2 f''^1 a''^3 d'''^1
    \bar "|"
    f'''^3 d'''^1 a''^3 f''^1 d''^2 a'^3 \clef bass f'^1
    d'^2 a^3 f^1 d^2 a,^4
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key f \major
    f,4^4_\markup \fontsize #-2 \bold \center-column { "1" "IV" } bes,^2_1 d^1_3 f^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } bes^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } d'^1_2 \clef treble f'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    bes'^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 d''^1_\thumbSign f''^3_2 bes''^1_\thumbSign d'''^2_1
    \bar "|"
    f'''^3_3 d'''^2_1 bes''^1_\thumbSign f''^3_2 d''^1_\thumbSign bes'^2_3 \clef bass f'^3_\thumbSign
    d'^1_2 bes^2_\thumbSign f^4_1 d^1_3 bes,^2_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key f \major
    f,4^4_\markup \fontsize #-2 \bold \center-column { "2" "IV" } bes,^2_1 des^1_3 f^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } bes^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } des'^1_2 \clef treble f'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    bes'^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 des''^1_\thumbSign f''^3_2 bes''^1_\thumbSign des'''^2_1
    \bar "|"
    f'''^3_3 des'''^2_1 bes''^1_\thumbSign f''^3_2 des''^1_\thumbSign bes'^2_3 \clef bass f'^3_\thumbSign
    des'^1_2 bes^2_\thumbSign f^4_1 des^1_3 bes,^\markup \fontsize #-2 \bold \center-column { "(4)" "2" }_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of F-Sharp
    \textMark \markup "Diminished Seventh of F-Sharp" \time 16/4 \clef bass \key fis \major
    eis,4^1_4 gis,^4_1 b,^1_4 cisis^4_1 eis^1_4 gis^4_1 b^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 cisis'^4_1
    \clef treble eis'^1_4 gis'^4_1 b'^1_3 cisis''^3_1 eis''^1_3 gis''^3_1 b''^1_3
    cisis'''^2_1
    \bar "|"
    eis'''^3_3 cisis'''^2_1 b''^1_3 gis''^3_1 eis''^1_3 cisis''^3_1 b'^1_3 gis'^4_1
    \clef bass eis'^1_4 cisis'^4_1 b^1_4 gis^4_1 eis^1_4 cisis^4_1 b,^1_4
    gis,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of F-Sharp
    \textMark \markup "Dominant Seventh of F-Sharp" \time 16/4 \clef bass \key fis \major
    eis,4^1_\markup \fontsize #-2 \bold \center-column { "1" "IV" } gis,^4_4 b,^2^\markup \fontsize #-2 \bold \center-column { "III" }_2 cis!^4_3 eis^1^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } gis^4_3 b^2_2 cis'!^4_3
    \clef treble eis'^1^\markup \fontsize #-2 \bold \center-column { "I" }_\markup \fontsize #-2 \bold \center-column { "1" "II" } gis'^4_3 b'^1_2 cis''!^2_3 eis''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } gis''^3_3 b''^1_1
    cis'''!^2_2
    \bar "|"
    eis'''^3_3 cis'''^2_2 b''^1_1 gis''^3_3 eis''^1_1 cis''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } b'^1_2 gis'^4_3
    \clef bass eis'^1_1 cis'^4^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "3" "III" } b^2_2 gis^4_3 eis^1_1 cis^4^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } b,^2_2
    gis,^\markup \fontsize #-2 \bold \center-column { "(1)" "4" }_4
    \bar "||"
  }
}
