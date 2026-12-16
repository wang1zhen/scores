\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 3.15
    \clef bass \key d \major
    \textMark \markup \italic "1.  D   ·   Major"
    d,4^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "IV" fis,^2 a,^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "III" d^3 fis^1_\markup \fontsize #-3 \bold "II" a^3 \clef treble d'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^2 a'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" \bar "|"
    d''^3 a'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^2_\markup \fontsize #-3 \bold "II" d'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass a^3 fis^1 d^3_\markup \fontsize #-3 \bold "III" a,^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis,^2_\markup \fontsize #-3 \bold "IV" \bar "||"
    \break

    % 6.15
    \clef bass \key f \minor
    \textMark \markup \italic "2.  F   ·   Minor"
    f,4^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "IV" aes,^2 c^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "III" f^3 aes^1_\markup \fontsize #-3 \bold "II" \clef treble c'^3 f'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } aes'^2 c''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" \bar "|"
    f''^3 c''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } aes'^2_\markup \fontsize #-3 \bold "II" f'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c'^3 \clef bass aes^1 f^3_\markup \fontsize #-3 \bold "III" c^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } aes,^2_\markup \fontsize #-3 \bold "IV" \bar "||"
    \break

    % 12.15
    \clef bass \key b \major
    \textMark \markup \italic "3.  B   ·   Major"
    b,4^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "IV" dis^2 fis^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "III" b^3 \clef treble dis'^1_\markup \fontsize #-3 \bold "II" fis'^3 b'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } dis''^2 fis''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" \bar "|"
    b''^3 fis''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } dis''^2_\markup \fontsize #-3 \bold "II" b'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^3 dis'^1 \clef bass b^3_\markup \fontsize #-3 \bold "III" fis^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } dis^2_\markup \fontsize #-3 \bold "IV" \bar "||"
  }
}
