\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p72: Key of B-Flat
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: B-Flat Minor
    \textMark \markup "B-Flat Minor" \time 12/4 \clef bass \key bes \major
    bes,4^4_\markup \fontsize #-2 \bold \center-column { "2" "(4)" } des^1_1 f^4_3 bes^2_2 des'^1_1 f'^3_3 \clef treble bes'^2_2
    des''^1_1 f''^3_3 bes''^1_2 des'''^3_1 f'''^1_2
    \bar "|"
    bes'''^3_3 f'''^1_2 des'''^3_1 bes''^1_2 f''^3_3 des''^1_1 \clef bass bes'^2_2
    f'^3_3 des'^1_1 bes^2_2 f^4_3 des^1_1
    \bar "||"
    \break
    % line 2: B-Flat Major
    \textMark \markup "B-Flat Major" \time 12/4 \clef bass \key bes \major
    bes,4^4_\markup \fontsize #-2 \bold \center-column { "2" "(4)" } d!^1_1 f^4_3 bes^2_2 d'!^1_1 f'^3_3 \clef treble bes'^2_2
    d''!^1_1 f''^3_3 bes''^1_2 d'''!^3_1 f'''^1_2
    \bar "|"
    bes'''^3_3 f'''^1_2 d'''^3_1 bes''^1_2 f''^3_3 d''^1_1 \clef bass bes'^2_2
    f'^3_3 d'^1_1 bes^2_2 f^4_3 d^1_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key bes \major
    bes,4^1_4 d^4_1 fis^1_4 bes^4_1 d'^1_3 fis'^4_1 \clef treble bes'^1_3
    d''^3_1 fis''^1_3 bes''^3_1 d'''^1_3 fis'''^2_1
    \bar "|"
    bes'''^3_3 fis'''^2_1 d'''^1_3 bes''^3_1 fis''^1_3 d''^3_1 \clef bass bes'^1_3
    fis'^4_1 d'^1_3 bes^4_1 fis^1_4 d^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key bes \major
    bes,4^1_\markup \fontsize #-2 \bold \center-column { "IV" } d^3 g^2_\markup \fontsize #-2 \bold \center-column { "III" } bes^1 d'^3 g'^2_\markup \fontsize #-2 \bold \center-column { "II" } \clef treble bes'^1
    d''^3 g''^2_\markup \fontsize #-2 \bold \center-column { "I" } bes''^1 d'''^3 g'''^1
    \bar "|"
    bes'''^2 g'''^1 d'''^3 bes''^1 g''^2 d''^3 \clef bass bes'^1
    g'^2 d'^3 bes^1 g^2 d^3
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key bes \major
    bes,4^4_\markup \fontsize #-2 \bold \center-column { "4" "IV" } ees^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 g^1_3 bes^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } ees'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } g'^1_2 \clef treble bes'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    ees''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 g''^1_\thumbSign bes''^3_2 ees'''^1_\thumbSign g'''^2_1
    \bar "|"
    bes'''^3_2 g'''^2_1 ees'''^1_\thumbSign bes''^3_2 g''^1_\thumbSign ees''^2_3 \clef bass bes'^3_\thumbSign
    g'^1_2 ees'^2_\thumbSign bes^3_1 g^1_3 ees^2_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key bes \major
    bes,4^4_\markup \fontsize #-2 \bold \center-column { "4" "IV" } ees^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 ges^1_3 bes^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } ees'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } ges'^1_2 \clef treble bes'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    ees''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 ges''^1_\thumbSign bes''^3_2 ees'''^1_\thumbSign ges'''^2_1
    \bar "|"
    bes'''^3_3 ges'''^2_1 ees'''^1_\thumbSign bes''^3_2 ges''^1_\thumbSign ees''^2_3 \clef bass bes'^3_\thumbSign
    ges'^1_2 ees'^2_\thumbSign bes^3_1 ges^1_3 ees^2_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of B
    \textMark \markup "Diminished Seventh of B" \time 16/4 \clef bass \key b \major
    ais,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } cis^4_1 e^1^\markup \fontsize #-2 \bold \center-column { "II" }_4 fisis^4_\markup \fontsize #-2 \bold \center-column { "1" "II" } ais^1_4 cis'^4_\markup \fontsize #-2 \bold \center-column { "1" "I" } e'^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 fisis'^4_1
    \clef treble ais'^1_3 cis''^3_1 e''^1_3 fisis''^3_1 ais''^1_3 cis'''^3_1 e'''^1_3
    fisis'''^2_1
    \bar "|"
    ais'''^3_2 fisis'''^2_1 e'''^1_3 cis'''^3_1 ais''^1_3 fisis''^3_1 e''^1_3 cis''^3_1
    \clef bass ais'^1_3 fisis'^4_1 e'^1_4 cis'^4_1 ais^1_4 fisis^4_1 e^1_4
    cis^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of B
    \textMark \markup "Dominant Seventh of B" \time 16/4 \clef bass \key b \major
    ais,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "IV" } cis^4_3 e^2_2 fis!^4_3 ais^1^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } cis'^4_3 e'^1^\markup \fontsize #-2 \bold \center-column { "I" }_2 fis'!^3_3
    \clef treble ais'^1_\markup \fontsize #-2 \bold \center-column { "1" "II" } cis''^3_3 e''^1_2 fis''!^2_3 ais''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } cis'''^3_3 e'''^1_1
    fis'''!^2_2
    \bar "|"
    ais'''^3_3 fis'''^2_2 e'''^1_1 cis'''^3_3 ais''^1_1 fis''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } e''^1_2 cis''^3_3
    \clef bass ais'^1_1 fis'^3_\markup \fontsize #-2 \bold \center-column { "3" "III" } e'^1_2 cis'^4^\markup \fontsize #-2 \bold \center-column { "II" }_3 ais^1_1 fis^4^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } e^2_2
    cis^\markup \fontsize #-2 \bold \center-column { "(1)" "4" }_3
    \bar "||"
  }
}
