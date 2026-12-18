\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 3.1
    \clef bass \key d \major
    \textMark \markup \italic "1.  D   ·   Minor"
    d,4^1_1 f,^1_4 a,^4_1 d^2_4 f^1_1 a^3_4 \clef treble d'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^1_2 a'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    d''^2_3 a'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^1_2 d'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass a^3_4 f^1_1 d^2_4 a,^4_1 f,^1_4 \bar "||"
    \break

    % 3.2
    \clef bass \key d \major
    \textMark \markup \italic "2.  D   ·   Flat submediant six"
    d,4^1 f,^4 bes,^2 d^1 f^4 bes^2 \clef treble d'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^3_2 bes'^2_1 \bar "|"
    d''^4_3 bes'^2_1 f'^3_2 d'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass bes^2 f^4 d^1 bes,^2 f,^4 \bar "||"
    \break

    % 3.3
    \clef bass \key d \major
    \textMark \markup \italic "3.  D   ·   Augmented"
    d,4^1 fis,^4 ais,^1 d^4 fis^1 ais^4 \clef treble d'^1 fis'^4 ais'^1 \bar "|"
    d''^3 ais'^1 fis'^4 d'^1 \clef bass ais^4 fis^1 d^4 ais,^1 fis,^4 \bar "||"
    \break

    % 3.4
    \clef bass \key d \major
    \textMark \markup \italic "4.  D   ·   Relative minor six"
    d,4^1 fis,^4 b,^2 d^1 fis^4 b^2 \clef treble d'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^3_2 b'^2_1 \bar "|"
    d''^4_3 b'^2_1 fis'^3_2 d'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass b^2 fis^4 d^1 b,^2 fis,^4 \bar "||"
    \break

    % 3.5
    \clef bass \key d \major
    \textMark \markup \italic "5.  Dominant Seventh of G"
    d,4^1 fis,^4 a,^1 c^2 d^4 fis^1_\markup \fontsize #-3 \bold "II" a^4 \clef treble c'^2 d'^3 fis'^1_\markup \fontsize #-3 \bold "I" a'^3 c''^2 \bar "|"
    d''^3 c''^2 a'^3 fis'^1 d'^3 c'^2 \clef bass a^4 fis^1 d^4 c^2 a,^1 fis,^4 \bar "||"
    \break

    % 3.6
    \clef bass \key d \major
    \textMark \markup \italic "6.  D   ·   Subdominant six-four"
    d,4^1 g,^4 b,^1 d^4 g^2 b^1 \clef treble d'^3 g'^2 b'^1 \bar "|"
    d''^3 b'^1 g'^2 d'^3 \clef bass b^1 g^2 d^4 b,^1 g,^4 \bar "||"
    \break

    % 3.7
    \clef bass \key d \major
    \textMark \markup \italic "7.  D   ·   Minor subdominant six-four"
    d,4^1 g,^4 bes,^1 d^4 g^2 bes^1 \clef treble d'^3 g'^2 bes'^1 \bar "|"
    d''^3 bes'^1 g'^2 d'^3 \clef bass bes^1 g^2 d^4 bes,^1 g,^4 \bar "||"
    \break

    % 3.8
    \clef bass \key d \major
    \textMark \markup \italic "8.  D with Four-three Suspension"
    d,4^1 g,^1 a,^2 d^1_\markup \fontsize #-3 \bold "III" g^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" a^1 \clef treble d'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" g'^3 a'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    d''^3 a'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^3 d'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass a^1_\markup \fontsize #-3 \bold "II" g^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d^1_\markup \fontsize #-3 \bold "III" a,^2_\markup \fontsize #-3 \bold "IV" g,^1 \bar "||"
    \break

    % 3.9
    \clef bass \key d \major
    \textMark \markup \italic "9.  D   ·   Major"
    d,4^1_1 fis,^1_4 a,^4_1 d^2_4 fis^1_1 a^3_4 \clef treble d'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^1_2 a'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    d''^2_3 a'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^1_2 d'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass a^3_4 fis^1_1 d^2_4 a,^4_1 fis,^1_4 \bar "||"
    \break

    % 3.10
    \clef bass \key ees \major
    \textMark \markup \italic "10.  Dominant Seventh of E♭"
    d,4^1 f,^4 aes,^2 bes,^4 d^1 f^4 aes^2 bes^3 \clef treble d'^1 f'^3 aes'^2 bes'^3 \bar "|"
    d''^1 bes'^3 aes'^2 f'^3 d'^1 \clef bass bes^3 aes^2 f^4 d^1 bes,^4 aes,^2 f,^4_3 \bar "||"
  }
}
