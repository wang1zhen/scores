\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p71: Key of A
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: A Minor
    \textMark \markup "A Minor" \time 12/4 \clef bass \key a \major
    a,4^4_\markup \fontsize #-2 \bold \center-column { "2" "(3)" } c^1_1 e^4_3 a^2_2 c'^1_1 e'^3_3 \clef treble a'^2_2
    c''^1_1 e''^3_3 a''^1_2 c'''^3_1 e'''^1_2
    \bar "|"
    a'''^3_3 e'''^1_2 c'''^3_1 a''^1_2 e''^3_3 c''^1_1 \clef bass a'^2_2
    e'^3_3 c'^1_1 a^2_2 e^4_3 c^1_1
    \bar "||"
    \break
    % line 2: A Major
    \textMark \markup "A Major" \time 12/4 \clef bass \key a \major
    a,4^4_\markup \fontsize #-2 \bold \center-column { "2" "(3)" } cis!^1_1 e^4_3 a^2_2 cis'!^1_1 e'^3_3 \clef treble a'^2_2
    cis''!^1_1 e''^3_3 a''^1_2 cis'''!^3_1 e'''^1_2
    \bar "|"
    a'''^3_3 e'''^1_2 cis'''^3_1 a''^1_2 e''^3_3 cis''^1_1 \clef bass a'^2_2
    e'^3_3 cis'^1_1 a^2_2 e^4_3 cis^1_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key a \major
    a,4^1_4 cis^4_1 eis^1_4 a^4_1 cis'^1_4 eis'^4_1 \clef treble a'^1_3
    cis''^3_1 eis''^1_3 a''^3_1 cis'''^1_3 eis'''^2_1
    \bar "|"
    a'''^3_3 eis'''^2_1 cis'''^1_3 a''^3_1 eis''^1_3 cis''^3_1 \clef bass a'^1_3
    eis'^4_1 cis'^1_4 a^4_1 eis^1_4 cis^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key a \major
    a,4^1_\markup \fontsize #-2 \bold \center-column { "IV" } cis^3 fis^2_\markup \fontsize #-2 \bold \center-column { "III" } a^1 cis'^3 fis'^2_\markup \fontsize #-2 \bold \center-column { "II" } \clef treble a'^1
    cis''^3 fis''^2_\markup \fontsize #-2 \bold \center-column { "I" } a''^1 cis'''^3 fis'''^1
    \bar "|"
    a'''^2 fis'''^1 cis'''^3 a''^1 fis''^2 cis''^3 \clef bass a'^1
    fis'^2 cis'^3 a^1 fis^2 cis^3
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key a \major
    a,4^4_\markup \fontsize #-2 \bold \center-column { "2" "IV" } d^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 fis^1_3 a^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } d'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } fis'^1_2 \clef treble a'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    d''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 fis''^1_\thumbSign a''^3_2 d'''^1_\thumbSign fis'''^2_1
    \bar "|"
    a'''^3_2 fis'''^2_1 d'''^1_\thumbSign a''^3_2 fis''^1_\thumbSign d''^2_3 \clef bass a'^3_\thumbSign
    fis'^1_2 d'^2_\thumbSign a^3_1 fis^1_3 d^2_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key a \major
    a,4^4_\markup \fontsize #-2 \bold \center-column { "2" "IV" } d^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 f^1_3 a^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } d'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } f'^1_2 \clef treble a'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    d''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 f''^1_\thumbSign a''^3_2 d'''^1_\thumbSign f'''^2_1
    \bar "|"
    a'''^3_3 f'''^2_1 d'''^1_\thumbSign a''^3_2 f''^1_\thumbSign d''^2_3 \clef bass a'^3_\thumbSign
    f'^1_2 d'^2_\thumbSign a^3_1 f^1_3 d^2_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of B-Flat
    \textMark \markup "Diminished Seventh of B-Flat" \time 16/4 \clef bass \key bes \major
    a,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } c^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } ees^1^\markup \fontsize #-2 \bold \center-column { "II" }_4 fis^4_\markup \fontsize #-2 \bold \center-column { "1" "II" } a^1_4 c'^4_\markup \fontsize #-2 \bold \center-column { "1" "I" } ees'^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 fis'^4_1
    \clef treble a'^1_3 c''^3_1 ees''^1_3 fis''^3_1 a''^1_3 c'''^3_1 ees'''^1_3
    fis'''^2_1
    \bar "|"
    a'''^3_2 fis'''^2_1 ees'''^1_3 c'''^3_1 a''^1_3 fis''^3_1 ees''^1_3 c''^3_1
    \clef bass a'^1_3 fis'^4_1 ees'^1_4 c'^4_1 a^1_4 fis^4_1 ees^1_4
    c^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of B-Flat
    \textMark \markup "Dominant Seventh of B-Flat" \time 16/4 \clef bass \key bes \major
    a,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "IV" } c^4_3 ees^2_2 f!^4_3 a^1^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } c'^4_3 ees'^1^\markup \fontsize #-2 \bold \center-column { "I" }_2 f'!^3_3
    \clef treble a'^1_\markup \fontsize #-2 \bold \center-column { "1" "II" } c''^3_3 ees''^1_2 f''!^2_3 a''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } c'''^3_3 ees'''^1_1
    f'''!^2_2
    \bar "|"
    a'''^3_3 f'''^2_2 ees'''^1_1 c'''^3_3 a''^1_1 f''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } ees''^1_2 c''^3_3
    \clef bass a'^1_1 f'^3_\markup \fontsize #-2 \bold \center-column { "3" "III" } ees'^1_2 c'^4^\markup \fontsize #-2 \bold \center-column { "II" }_3 a^1_1 f^4^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } ees^2_2
    c^\markup \fontsize #-2 \bold \center-column { "(1)" "4" }_3
    \bar "||"
  }
}
