\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 4.1
    \clef bass \key ees \major
    \textMark \markup \italic "1.  E♭   ·   Minor"
    ees,4^2_1 ges,^1_4 bes,^4_1 ees^2_4 ges^1_1 bes^3_4 \clef treble ees'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ges'^1_2 bes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    ees''^2_3 bes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ges'^1_2 ees'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass bes^3_4 ges^1_1 ees^2_4 bes,^4_1 ges,^1_4 \bar "||"
    \break

    % 4.2
    \clef bass \key ees \major
    \textMark \markup \italic "2.  E♭   ·   Flat submediant six"
    ees,4^1 ges,^4 ces^2 ees^1 ges^4 \clef treble ces'^2 ees'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ges'^3_2 ces''^2_1 \bar "|"
    ees''^4_3 ces''^2_1 ges'^3_2 ees'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ces'^2 \clef bass ges^4 ees^1 ces^2 ges,^4 \bar "||"
    \break

    % 4.3
    \clef bass \key ees \major
    \textMark \markup \italic "3.  E♭   ·   Augmented"
    ees,4^1 g,^4 b,^1 ees^4 g^1 b^4 \clef treble ees'^1 g'^4 b'^1 \bar "|"
    ees''^3 b'^1 g'^4 ees'^1 \clef bass b^4 g^1 ees^4 b,^1 g,^4 \bar "||"
    \break

    % 4.4
    \clef bass \key ees \major
    \textMark \markup \italic "4.  E♭   ·   Relative minor six"
    ees,4^1 g,^4 c^2 ees^1 g^3 \clef treble c'^2 ees'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^3_2 c''^2_1 \bar "|"
    ees''^4_3 c''^2_1 g'^3_2 ees'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c'^2 \clef bass g^3 ees^1 c^2 g,^4 \bar "||"
    \break

    % 4.5
    \clef bass \key ees \major
    \textMark \markup \italic "5.  Dominant Seventh of A♭"
    ees,4^1 g,^4 bes,^1 des^2 ees^4 g^1_\markup \fontsize #-3 \bold "II" bes^4 \clef treble des'^2 ees'^3 g'^1_\markup \fontsize #-3 \bold "I" bes'^3 des''^2 \bar "|"
    ees''^3 des''^2 bes'^3 g'^1 ees'^3 des'^2 \clef bass bes^4 g^1 ees^4 des^2 bes,^1 g,^4 \bar "||"
    \break

    % 4.6
    \clef bass \key ees \major
    \textMark \markup \italic "6.  E♭   ·   Subdominant six-four"
    ees,4^1 aes,^4 c^1 ees^4 aes^2 \clef treble c'^1 ees'^3 aes'^2 c''^1 \bar "|"
    ees''^3 c''^1 aes'^2 ees'^3 c'^1 \clef bass aes^2 ees^4 c^1 aes,^4 \bar "||"
    \break

    % 4.7
    \clef bass \key ees \major
    \textMark \markup \italic "7.  E♭   ·   Minor subdominant six-four"
    ees,4^1 aes,^4 ces^1 ees^4 aes^2 \clef treble ces'^1 ees'^3 aes'^2 ces''^1 \bar "|"
    ees''^3 ces''^1 aes'^2 ees'^3 ces'^1 \clef bass aes^2 ees^4 ces^1 aes,^4 \bar "||"
    \break

    % 4.8
    \clef bass \key ees \major
    \textMark \markup \italic "8.  E♭ with Four-three Suspension"
    ees,4^1 aes,^1 bes,^2 ees^1_\markup \fontsize #-3 \bold "III" aes^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" bes^1 \clef treble ees'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" aes'^3 bes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    ees''^3 bes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } aes'^3 ees'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass bes^1_\markup \fontsize #-3 \bold "II" aes^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees^1_\markup \fontsize #-3 \bold "III" bes,^2_\markup \fontsize #-3 \bold "IV" aes,^1 \bar "||"
    \break

    % 4.9
    \clef bass \key ees \major
    \textMark \markup \italic "9.  E♭   ·   Major"
    ees,4^1_1 g,^1_4 bes,^4_1 ees^2_4 g^1_1 bes^3_4 \clef treble ees'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^1_2 bes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    ees''^2_3 bes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^1_2 ees'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass bes^3_4 g^1_1 ees^2_4 bes,^4_1 g,^1_4 \bar "||"
    \break

    % 4.10
    \clef bass \key e \major
    \textMark \markup \italic "10.  Dominant Seventh of E"
    dis,4^1 fis,^4 a,^2 b,^4 dis^1 fis^4 a^2 b^3 \clef treble dis'^1 fis'^3 a'^2 b'^3 \bar "|"
    dis''^1 b'^3 a'^2 fis'^3 dis'^1 \clef bass b^3 a^2 fis^4 dis^1 b,^4 a,^2 fis,^4_3 \bar "||"
  }
}
