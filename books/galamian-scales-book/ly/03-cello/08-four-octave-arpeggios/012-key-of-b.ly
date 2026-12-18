\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 8, source PDF p73: Key of B
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \autoLineBreaksOff
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.printKeyCancellation = ##f
    \override Staff.KeyCancellation.break-visibility = #all-invisible
    % line 1: B Minor
    \textMark \markup "B Minor" \time 12/4 \clef bass \key b \major
    b,4^4_\markup \fontsize #-2 \bold \center-column { "2" "(4)" } d^1_1 fis^4_3 b^2_2 d'^1_1 fis'^3_3 \clef treble b'^2_2
    d''^1_1 fis''^3_3 b''^1_2 d'''^3_1 fis'''^1_2
    \bar "|"
    b'''^3_3 fis'''^1_2 d'''^3_1 b''^1_2 fis''^3_3 d''^1_1 \clef bass b'^2_2
    fis'^3_3 d'^1_1 b^2_2 fis^4_3 d^1_1
    \bar "||"
    \break
    % line 2: B Major
    \textMark \markup "B Major" \time 12/4 \clef bass \key b \major
    b,4^4_\markup \fontsize #-2 \bold \center-column { "2" "(4)" } dis!^1_1 fis^4_3 b^2_2 dis'!^1_1 fis'^3_3 \clef treble b'^2_2
    dis''!^1_1 fis''^3_3 b''^1_2 dis'''!^3_1 fis'''^1_2
    \bar "|"
    b'''^3_3 fis'''^1_2 dis'''^3_1 b''^1_2 fis''^3_3 dis''^1_1 \clef bass b'^2_2
    fis'^3_3 dis'^1_1 b^2_2 fis^4_3 dis^1_1
    \bar "||"
    \break
    % line 3: Augmented
    \textMark \markup "Augmented" \time 12/4 \clef bass \key b \major
    b,4^1_4 dis^4_1 fisis^1_3 b^4_1 dis'^1_3 fisis'^4_1 \clef treble b'^1_3
    dis''^3_1 fisis''^1_3 b''^3_1 dis'''^1_3 fisis'''^2_1
    \bar "|"
    b'''^3_3 fisis'''^2_1 dis'''^1_3 b''^3_1 fisis''^1_3 dis''^3_1 \clef bass b'^1_3
    fisis'^4_1 dis'^1_3 b^4_1 fisis^1_3 dis^4_1
    \bar "||"
    \break
    % line 4: Relative Minor Six
    \textMark \markup "Relative Minor Six" \time 12/4 \clef bass \key b \major
    b,4^1_\markup \fontsize #-2 \bold \center-column { "IV" } dis^3 gis^2_\markup \fontsize #-2 \bold \center-column { "III" } b^1 dis'^3 gis'^2_\markup \fontsize #-2 \bold \center-column { "II" } \clef treble b'^1_\markup \fontsize #-2 \bold \center-column { "I" }
    dis''^3 gis''^2 b''^1 dis'''^3 gis'''^1
    \bar "|"
    b'''^2 gis'''^1 dis'''^3 b''^1 gis''^2 dis''^3 \clef bass b'^1
    gis'^2 dis'^3 b^1 gis^2 dis^3
    \bar "||"
    \break
    % line 5: Subdominant Six-four
    \textMark \markup "Subdominant Six-four" \time 12/4 \clef bass \key b \major
    b,4^4_\markup \fontsize #-2 \bold \center-column { "4" "IV" } e^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 gis^1_3 b^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } e'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } gis'^1_2 \clef treble b'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    e''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 gis''^1_\thumbSign b''^3_2 e'''^1_\thumbSign gis'''^2_1
    \bar "|"
    b'''^3_2 gis'''^2_1 e'''^1_\thumbSign b''^3_2 gis''^1_\thumbSign e''^2_3 \clef bass b'^3_\thumbSign
    gis'^1_2 e'^2_\thumbSign b^3_1 gis^1_3 e^2_1
    \bar "||"
    \break
    % line 6: Minor Subdominant Six-four
    \textMark \markup "Minor Subdominant Six-four" \time 12/4 \clef bass \key b \major
    b,4^4_\markup \fontsize #-2 \bold \center-column { "4" "IV" } e^2^\markup \fontsize #-2 \bold \center-column { "III" }_1 g^1_3 b^3_\markup \fontsize #-2 \bold \center-column { "1" "III" } e'^2^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "II" } g'^1_2 \clef treble b'^3_\markup \fontsize #-2 \bold \center-column { \fontsize #4 \musicglyph "scripts.thumb" "I" }
    e''^2^\markup \fontsize #-2 \bold \center-column { "I" }_3 g''^1_\thumbSign b''^3_2 e'''^1_\thumbSign g'''^2_1
    \bar "|"
    b'''^3_3 g'''^2_1 e'''^1_\thumbSign b''^3_2 g''^1_\thumbSign e''^2_3 \clef bass b'^3_\thumbSign
    g'^1_2 e'^2_\thumbSign b^3_1 g^1_3 e^2_1
    \bar "||"
    \break
    % line 7: Diminished Seventh of C
    \textMark \markup "Diminished Seventh of C" \time 16/4 \clef bass \key c \major
    b,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "4" "IV" } d^4_\markup \fontsize #-2 \bold \center-column { "1" "III" } f^1^\markup \fontsize #-2 \bold \center-column { "II" }_4 gis^4_\markup \fontsize #-2 \bold \center-column { "1" "II" } b^1^\markup \fontsize #-2 \bold \center-column { "I" }_4 d'^4_\markup \fontsize #-2 \bold \center-column { "1" "I" } f'^1_4 gis'^4_1
    \clef treble b'^1_3 d''^3_1 f''^1_3 gis''^3_1 b''^1_3 d'''^3_1 f'''^1_3
    gis'''^2_1
    \bar "|"
    b'''^3_2 gis'''^2_1 f'''^1_3 d'''^3_1 b''^1_3 gis''^3_1 f''^1_3 d''^3_1
    \clef bass b'^1_3 gis'^4_1 f'^1_4 d'^4_1 b^1_4 gis^4_1 f^1_4
    d^4_1
    \bar "||"
    \break
    % line 8: Dominant Seventh of C
    \textMark \markup "Dominant Seventh of C" \time 16/4 \clef bass \key c \major
    b,4^1^\markup \fontsize #-2 \bold \center-column { "III" }_\markup \fontsize #-2 \bold \center-column { "1" "IV" } d^4_3 f^2^\markup \fontsize #-2 \bold \center-column { "II" }_2 g!^4_3 b^1^\markup \fontsize #-2 \bold \center-column { "I" }_\markup \fontsize #-2 \bold \center-column { "1" "III" } d'^4_3 f'^2_2 g'!^4_3
    \clef treble b'^1_\markup \fontsize #-2 \bold \center-column { "1" "II" } d''^3_3 f''^1_2 g''!^2_3 b''^1_\markup \fontsize #-2 \bold \center-column { "1" "I" } d'''^3_3 f'''^1_1
    g'''!^2_2
    \bar "|"
    b'''^3_3 g'''^2_2 f'''^1_1 d'''^3_3 b''^1_1 g''^2_\markup \fontsize #-2 \bold \center-column { "3" "II" } f''^1_2 d''^3_3
    \clef bass b'^1_1 g'^4_\markup \fontsize #-2 \bold \center-column { "3" "III" } f'^2_2 d'^4_3 b^1_1 g^4^\markup \fontsize #-2 \bold \center-column { "II" }_\markup \fontsize #-2 \bold \center-column { "3" "IV" } f^2_2
    d^4^\markup \fontsize #-2 \bold \center-column { "III" }_3
    \bar "|"
    \once \override NoteHead.duration-log = #0 c4^2_2
    \bar "||"
  }
}
