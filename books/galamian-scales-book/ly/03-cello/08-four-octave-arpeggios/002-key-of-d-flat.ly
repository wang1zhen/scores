\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p63: Key of D-Flat
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: D-Flat Minor
    \textMark \markup "D-Flat Minor" \time 12/4 \clef bass \key des \major
    des,4^1_1 fes,^4_1 aes,^1_4 des^4_2 fes^1_1 aes^4_3 \clef treble des'^2_2
    fes'^1_1 aes'^4_3 des''^1^\thumbSign_\markup \fingerRows "2" "2" fes''^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" aes''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2"
    \bar "|"
    des'''^3^\markup \fontsize #-2 \bold \center-column { "3" }_\markup \fingerRows "3" "4" aes''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2" fes''^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" des''^1^\thumbSign_\markup \fingerRows "2" "2" aes'^4_3 fes'^1_1 \clef bass des'^2_2
    aes^4_3 fes^1_1 des^4_2 aes,^1_4 fes,^4_1
    \bar "||"
    \break
    % line 2: D-Flat Major
    \textMark \markup "D-Flat Major" \time 12/4 \clef bass \key des \major
    des,4^1_1 f,!^4_1 aes,^1_4 des^4_2 f!^1_1 aes^4_3 \clef treble des'^2_2
    f'!^1_1 aes'^4_3 des''^1^\thumbSign_\markup \fingerRows "2" "2" f''!^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" aes''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2"
    \bar "|"
    des'''^3^\markup \fontsize #-2 \bold \center-column { "3" }_\markup \fingerRows "3" "4" aes''^1^\markup \fontsize #-2 \bold \center-column { "2" }_\markup \fingerRows "2" "2" f''^3^\markup \fontsize #-2 \bold \center-column { "1" }_\markup \fingerRows "1" "1" des''^1^\thumbSign_\markup \fingerRows "2" "2" aes'^4_3 f'^1_1 \clef bass des'^2_2
    aes^4_3 f^1_1 des^4_2 aes,^1_4 f,^4_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key des \major
    des,4^1_1 f,^4_1 a,^1_4 des^4_1 f^1_4 a^4_1 \clef treble des'^1_4
    f'^4_1 a'^1_3 des''^3_1 f''^1_3 a''^2_1
    \bar "|"
    des'''^3_3 a''^2_1 f''^1_3 des''^3_1 a'^1_3 f'^4_1 \clef bass des'^1_4
    a^4_1 f^1_4 des^4_1 a,^1_4 f,^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key des \major
    des,4^1 f,^4 bes,^2 des^1 f^4 bes^2 \clef treble des'^1
    f'^3 bes'^2 des''^1 f''^3 bes''^1
    \bar "|"
    des'''^3 bes''^1 f''^3 des''^1 bes'^2 f'^3 \clef bass des'^1
    bes^2 f^4 des^1 bes,^2 f,^4
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key des \major
    des,4^1_1 ges,^4_1 bes,^1_4 des^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } ges^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } bes^1_2 \clef treble des'^4_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    ges'^2_3 bes'^1_\thumbSign des''^3_2 ges''^1_\thumbSign bes''^2_1
    \bar "|"
    des'''^3_3 bes''^2_1 ges''^1_\thumbSign des''^3_2 bes'^1_\thumbSign ges'^2_3 \clef bass des'^4_\thumbSign
    bes^1_2 ges^2_\thumbSign des^4_1 bes,^1_4 ges,^4_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key des \major
    des,4^1_1 ges,^4_1 beses,^1_4 des^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } ges^2_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } beses^1_2 \clef treble des'^4_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    ges'^2_3 beses'^1_\thumbSign des''^3_2 ges''^1_\thumbSign beses''^2_1
    \bar "|"
    des'''^3_3 beses''^2_1 ges''^1_\thumbSign des''^3_2 beses'^1_\thumbSign ges'^2_3 \clef bass des'^4_\thumbSign
    beses^1_2 ges^2_\thumbSign des^4_1 beses,^1_4 ges,^4_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of D
    \textMark \markup "Diminished Seventh of D" \time 16/4 \clef bass \key d \major
    cis,4^1_1 e,^4_1 g,^1_4 ais,^4_1 cis^1_4 e^4_1 g^1_4 ais^4_\markup \fontsize #-2 \bold \center-column { "1" "I" }
    \clef treble cis'^1_4 e'^4_1 g'^1_4 ais'^3_1 cis''^1_3 e''^3_1 g''^1_3
    ais''^2_1
    \bar "|"
    cis'''^3_3 ais''^2_1 g''^1_3 e''^3_1 cis''^1_3 ais'^3_1 g'^1_4 e'^4_1
    \clef bass cis'^1_4 ais^4_1 g^1_4 e^4_1 cis^1_4 ais,^4_1 g,^1_4
    e,^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of D
    \textMark \markup "Dominant Seventh of D" \time 16/4 \clef bass \key d \major
    cis,4^1_\markup \fontsize #-2 \bold \center-column { "1" "IV" } e,^4_4 g,^2_2 a,!^4_4 cis^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } e^4_4 g^2^\markup \fontsize #-2 \bold \center-column { "II" }_2 a!^4_3
    \clef treble cis'^1^\markup \fontsize #-2 \bold \center-column { "I" }_\markup \fontsize #-2 \bold \center-column { "1" "II" } e'^4_3 g'^1_2 a'!^2_3 cis''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } e''^3_3 g''^1_1
    a''!^2_2
    \bar "|"
    cis'''^3_3 a''^2_2 g''^1_1 e''^3_3 cis''^1_1 a'^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } g'^1_2 e'^4_3
    \clef bass cis'^1_1 a^4^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "3" "III" } g^2_2 e^4^\markup \fontsize #-2 \bold \center-column { "III" }_4 cis^1_1 a,^4^\markup \fontsize #-2 \bold \center-column { "IV" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } g,^2_2
    e,^\markup \fontsize #-2 \bold \center-column { "(3)" "4" }_\markup \fontsize #-2 \bold \center-column { "4" "(3)" }
    \bar "||"
  }
}
