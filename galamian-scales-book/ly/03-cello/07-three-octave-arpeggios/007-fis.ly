\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 7.1
    \clef bass \key fis \major
    \textMark \markup \italic "1.  F♯   ·   Minor"
    fis,4^2_1 a,^1_4 cis^3_1 fis^2_4 a^1_1 \clef treble cis'^3_4 fis'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } a'^1_2 cis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    fis''^2_3 cis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } a'^1_2 fis'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } cis'^3_4 \clef bass a^1_1 fis^2_4 cis^3_1 a,^1_4 \bar "||"
    \break

    % 7.2
    \clef bass \key fis \major
    \textMark \markup \italic "2.  F♯   ·   Flat submediant six"
    fis,4^1 a,^4 d^2 fis^1 a^3 \clef treble d'^2 fis'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } a'^3_2 d''^2_1 \bar "|"
    fis''^4_3 d''^2_1 a'^3_2 fis'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d'^2 \clef bass a^3 fis^1 d^2 a,^4 \bar "||"
    \break

    % 7.3
    \clef bass \key fis \major
    \textMark \markup \italic "3.  F♯   ·   Augmented"
    fis,4^1 ais,^4 cisis^1 fis^4 ais^1 \clef treble cisis'^3 fis'^1 ais'^3 cisis''^1 \bar "|"
    fis''^3 cisis''^1 ais'^3 fis'^1 cisis'^3 \clef bass ais^1 fis^4 cisis^1 ais,^4 \bar "||"
    \break

    % 7.4
    \clef bass \key fis \major
    \textMark \markup \italic "4.  F♯   ·   Relative minor six"
    fis,4^1 ais,^4 dis^2 fis^1 ais^3 \clef treble dis'^2 fis'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ais'^3_2 dis''^2_1 \bar "|"
    fis''^4_3 dis''^2_1 ais'^3_2 fis'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } dis'^2 \clef bass ais^3 fis^1 dis^2 ais,^4 \bar "||"
    \break

    % 7.5
    \clef bass \key fis \major
    \textMark \markup \italic "5.  Dominant Seventh of B"
    fis,4^4_\markup \fontsize #-3 \bold "IV" ais,^1_\markup \fontsize #-3 \bold "III" cis^4 e^2 fis^4 ais^1_\markup \fontsize #-3 \bold "II" \clef treble cis'^4 e'^2 fis'^3 ais'^1_\markup \fontsize #-3 \bold "I" cis''^3 e''^2 \bar "|"
    fis''^3 e''^2 cis''^3 ais'^1 fis'^3 e'^2 cis'^4 \clef bass ais^1 fis^4 e^2 cis^4 ais,^1 \bar "||"
    \break

    % 7.6
    \clef bass \key fis \major
    \textMark \markup \italic "6.  F♯   ·   Subdominant six-four"
    fis,4^4 b,^2 dis^1 fis^4 b^2 \clef treble dis'^1 fis'^3 b'^2 dis''^1 \bar "|"
    fis''^3 dis''^1 b'^2 fis'^3 dis'^1 \clef bass b^2 fis^4 dis^1 b,^2 \bar "||"
    \break

    % 7.7
    \clef bass \key fis \major
    \textMark \markup \italic "7.  F♯   ·   Minor subdominant six-four"
    fis,4^4 b,^2 d^1 fis^4 b^2 \clef treble d'^1 fis'^3 b'^2 d''^1 \bar "|"
    fis''^3 d''^1 b'^2 fis'^3 d'^1 \clef bass b^2 fis^4 d^1 b,^2 \bar "||"
    \break

    % 7.8
    \clef bass \key fis \major
    \textMark \markup \italic "8.  F♯ with Four-three Suspension"
    fis,4^4_\markup \fontsize #-3 \bold "IV" b,^1 cis^2 fis^1_\markup \fontsize #-3 \bold "III" b^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" \clef treble cis'^1 fis'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" b'^3 cis''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    fis''^3 cis''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } b'^3 fis'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } cis'^1_\markup \fontsize #-3 \bold "II" \clef bass b^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis^1_\markup \fontsize #-3 \bold "III" cis^2_\markup \fontsize #-3 \bold "IV" b,^1 \bar "||"
    \break

    % 7.9
    \clef bass \key fis \major
    \textMark \markup \italic "9.  F♯   ·   Major"
    fis,4^1_1 ais,^1_4 cis^3_1 fis^2_4 ais^1_1 \clef treble cis'^3_4 fis'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ais'^1_2 cis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    fis''^2_3 cis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ais'^1_2 fis'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } cis'^3_4 \clef bass ais^1_1 fis^2_4 cis^3_1 ais,^1_4 \bar "||"
    \break

    % 7.10
    \clef bass \key g \major
    \textMark \markup \italic "10.  Dominant Seventh of G"
    fis,4^1 a,^4 c^2 d^3 fis^1 a^3 \clef treble c'^2 d'^3 fis'^1 a'^3 c''^2 d''^3 \bar "|"
    fis''^1 d''^3 c''^2 a'^3 fis'^1 d'^3 c'^2 \clef bass a^3 fis^1 d^3 c^2 a,^4_3 \bar "||"
  }
}
