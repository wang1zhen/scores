\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 1.1
    \clef bass \key c \major
    \textMark \markup \italic "1.  C   ·   Minor"
    c,4^0_0 ees,_2 g,^4_0 c^2_4 ees^1_1 g^3_4 \clef treble c'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees'^1_2 g'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    c''^2_3 g'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees'^1_2 c'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass g^3_4 ees^1_1 c^2_4 g,^4_0 ees,^1_2 \bar "||"
    \break

    % 1.2
    \clef bass \key c \major
    \textMark \markup \italic "2.  C   ·   Flat submediant six"
    c,4^0 ees,^2 aes,^1 c^1 ees^4 aes^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef treble c'^1 ees'^3_2 aes'^2_1 \bar "|"
    c''^4_3 aes'^2_1 ees'^3_2 c'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass aes^2 ees^4 c^1 aes,^1 ees,^2 \bar "||"
    \break

    % 1.3
    \clef bass \key c \major
    \textMark \markup \italic "3.  C   ·   Augmented"
    c,4^0 e,^\markup \fontsize #-3 \bold \center-column { "(4)" "3" } gis,^1 c^4 e^1 gis^4 \clef treble c'^1 e'^4 gis'^1 \bar "|"
    c''^3 gis'^1 e'^4 c'^1 \clef bass gis^4 e^1 c^4 gis,^1 e,^\markup \fontsize #-3 \bold \center-column { "(4)" "3" } \bar "||"
    \break

    % 1.4
    \clef bass \key c \major
    \textMark \markup \italic "4.  C   ·   Relative minor six"
    c,4^0 e,^3 a,^1 c^1 e^4 a^2 \clef treble c'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e'^3_2 a'^2_1 \bar "|"
    c''^4_3 a'^2_1 e'^3_2 c'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass a^2 e^4 c^1 a,^1 e,^3 \bar "||"
    \break

    % 1.5
    \clef bass \key c \major
    \textMark \markup \italic "5.  Dominant Seventh of F"
    c,4^0 e,^3 g,^0 bes,^2 c^4 e^1 g^4 bes^2 \clef treble c'^4 e'^1 g'^4 bes'^2 \bar "|"
    c''^3 bes'^2 g'^4 e'^1 c'^4 \clef bass bes^2 g^4 e^1 c^4 bes,^2 g,^0 e,^3 \bar "||"
    \break

    % 1.6
    \clef bass \key c \major
    \textMark \markup \italic "6.  C   ·   Subdominant six-four"
    c,4^0 f,^4 a,^1 c^4 f^2 a^1 \clef treble c'^4 f'^2 a'^1 \bar "|"
    c''^3 a'^1 f'^2 c'^4 \clef bass a^1 f^2 c^4 a,^1 f,^4 \bar "||"
    \break

    % 1.7
    \clef bass \key c \major
    \textMark \markup \italic "7.  C   ·   Minor subdominant six-four"
    c,4^0 f,^4 aes,^1 c^4 f^2 aes^1 \clef treble c'^4 f'^2 aes'^1 \bar "|"
    c''^3 aes'^1 f'^2 c'^4 \clef bass aes^1 f^2 c^4 aes,^1 f,^4 \bar "||"
    \break

    % 1.8
    \clef bass \key c \major
    \textMark \markup \italic "8.  C with Four-three Suspension"
    c,4^0 f,^1 g,^2 c^1_\markup \fontsize #-3 \bold "III" f^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" g^1 \clef treble c'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" f'^3 g'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    c''^3 g'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^3 c'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass g^1_\markup \fontsize #-3 \bold "II" f^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c^1_\markup \fontsize #-3 \bold "III" g,^2_\markup \fontsize #-3 \bold "IV" f,^1 \bar "||"
    \break

    % 1.9
    \clef bass \key c \major
    \textMark \markup \italic "9.  C   ·   Major"
    c,4^0_0 e,^1_3 g,^4_0 c^2_4 e^1_1 g^3_4 \clef treble c'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e'^1_2 g'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    c''^2_3 g'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e'^1_2 c'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass g^3_4 e^1_1 c^2_4 g,^4_0 e,_3 \bar "||"
    \break

    % 1.10
    \clef bass \key des \major
    \textMark \markup \italic "10.  Dominant Seventh of D♭"
    c,4^0 ees,^2 ges,^2 aes,^4 c^1 ees^4 ges^2 aes^3 \clef treble c'^1 ees'^3 ges'^2 aes'^3 \bar "|"
    c''^1 aes'^3 ges'^2 ees'^3 c'^1 \clef bass aes^3 ges^2 ees^4 c^1 aes,^4 ges,^2 ees,^2_3 \bar "||"
  }
}
