\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 6.1
    \clef bass \key f \major
    \textMark \markup \italic "1.  F   ·   Minor"
    f,4^2_1 aes,^1_4 c^3_1 f^2_4 aes^1_1 \clef treble c'^3_4 f'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } aes'^1_2 c''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    f''^2_3 c''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } aes'^1_2 f'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c'^3_4 \clef bass aes^1_1 f^2_4 c^3_1 aes,^1_4 \bar "||"
    \break

    % 6.2
    \clef bass \key f \major
    \textMark \markup \italic "2.  F   ·   Flat submediant six"
    f,4^1 aes,^4 des^2 f^1 aes^3 \clef treble des'^2 f'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } aes'^3_2 des''^2_1 \bar "|"
    f''^4_3 des''^2_1 aes'^3_2 f'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } des'^2 \clef bass aes^3 f^1 des^2 aes,^4 \bar "||"
    \break

    % 6.3
    \clef bass \key f \major
    \textMark \markup \italic "3.  F   ·   Augmented"
    f,4^1 a,^4 cis^1 f^4 a^1 \clef treble cis'^4 f'^1 a'^3 cis''^1 \bar "|"
    f''^3 cis''^1 a'^3 f'^1 cis'^4 \clef bass a^1 f^4 cis^1 a,^4 \bar "||"
    \break

    % 6.4
    \clef bass \key f \major
    \textMark \markup \italic "4.  F   ·   Relative minor six"
    f,4^1 a,^4 d^2 f^1 a^3 \clef treble d'^2 f'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } a'^3_2 d''^2_1 \bar "|"
    f''^4_3 d''^2_1 a'^3_2 f'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d'^2 \clef bass a^3 f^1 d^2 a,^4 \bar "||"
    \break

    % 6.5
    \clef bass \key f \major
    \textMark \markup \italic "5.  Dominant Seventh of B♭"
    f,4^4_\markup \fontsize #-3 \bold "IV" a,^1_\markup \fontsize #-3 \bold "III" c^4 ees^2 f^4 a^1_\markup \fontsize #-3 \bold "II" \clef treble c'^4 ees'^2 f'^3 a'^1_\markup \fontsize #-3 \bold "I" c''^3 ees''^2 \bar "|"
    f''^3 ees''^2 c''^3 a'^1 f'^3 ees'^2 c'^4 \clef bass a^1 f^4 ees^2 c^4 a,^1 \bar "||"
    \break

    % 6.6
    \clef bass \key f \major
    \textMark \markup \italic "6.  F   ·   Subdominant six-four"
    f,4^4 bes,^2 d^1 f^4 bes^2 \clef treble d'^1 f'^3 bes'^2 d''^1 \bar "|"
    f''^3 d''^1 bes'^2 f'^3 d'^1 \clef bass bes^2 f^4 d^1 bes,^2 \bar "||"
    \break

    % 6.7
    \clef bass \key f \major
    \textMark \markup \italic "7.  F   ·   Minor subdominant six-four"
    f,4^4 bes,^2 des^1 f^4 bes^2 \clef treble des'^1 f'^3 bes'^2 des''^1 \bar "|"
    f''^3 des''^1 bes'^2 f'^3 des'^1 \clef bass bes^2 f^4 des^1 bes,^2 \bar "||"
    \break

    % 6.8
    \clef bass \key f \major
    \textMark \markup \italic "8.  F with Four-three Suspension"
    f,4^4_\markup \fontsize #-3 \bold "IV" bes,^1 c^2 f^1_\markup \fontsize #-3 \bold "III" bes^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" \clef treble c'^1 f'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" bes'^3 c''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    f''^3 c''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } bes'^3 f'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c'^1_\markup \fontsize #-3 \bold "II" \clef bass bes^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f^1_\markup \fontsize #-3 \bold "III" c^2_\markup \fontsize #-3 \bold "IV" bes,^1 \bar "||"
    \break

    % 6.9
    \clef bass \key f \major
    \textMark \markup \italic "9.  F   ·   Major"
    f,4^1_1 a,^1_4 c^3_1 f^2_4 a^1_1 \clef treble c'^3_4 f'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } a'^1_2 c''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    f''^2_3 c''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } a'^1_2 f'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c'^3_4 \clef bass a^1_1 f^2_4 c^3_1 a,^1_4 \bar "||"
    \break

    % 6.10
    \clef bass \key fis \major
    \textMark \markup \italic "10.  Dominant Seventh of F♯"
    eis,4^1 gis,^4 b,^2 cis^3 eis^1 gis^3 b^2 \clef treble cis'^3 eis'^1 gis'^3 b'^2 cis''^3 \bar "|"
    eis''^1 cis''^3 b'^2 gis'^3 eis'^1 cis'^3 \clef bass b^2 gis^3 eis^1 cis^3 b,^2 gis,^4_3 \bar "||"
  }
}
