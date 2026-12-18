\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 5.1
    \clef bass \key e \major
    \textMark \markup \italic "1.  E   ·   Minor"
    e,4^2_1 g,^1_4 b,^4_1 e^2_4 g^1_1 b^3_4 \clef treble e'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^1_2 b'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    e''^2_3 b'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^1_2 e'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass b^3_4 g^1_1 e^2_4 b,^4_1 g,^1_4 \bar "||"
    \break

    % 5.2
    \clef bass \key e \major
    \textMark \markup \italic "2.  E   ·   Flat submediant six"
    e,4^1 g,^4 c^2 e^1 g^3 \clef treble c'^2 e'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^3_2 c''^2_1 \bar "|"
    e''^4_3 c''^2_1 g'^3_2 e'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c'^2 \clef bass g^3 e^1 c^2 g,^4 \bar "||"
    \break

    % 5.3
    \clef bass \key e \major
    \textMark \markup \italic "3.  E   ·   Augmented"
    e,4^1 gis,^4 bis,^1 e^4 gis^1 bis^4 \clef treble e'^1 gis'^4 bis'^1 \bar "|"
    e''^3 bis'^1 gis'^4 e'^1 \clef bass bis^4 gis^1 e^4 bis,^1 gis,^4 \bar "||"
    \break

    % 5.4
    \clef bass \key e \major
    \textMark \markup \italic "4.  E   ·   Relative minor six"
    e,4^1 gis,^4 cis^2 e^1 gis^3 \clef treble cis'^2 e'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } gis'^3_2 cis''^2_1 \bar "|"
    e''^4_3 cis''^2_1 gis'^3_2 e'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } cis'^2 \clef bass gis^3 e^1 cis^2 gis,^4 \bar "||"
    \break

    % 5.5
    \clef bass \key e \major
    \textMark \markup \italic "5.  Dominant Seventh of A"
    e,4^1_4 gis,^4_1 b,^1_4 d^2_2 e^4 gis^1 b^4 \clef treble d'^2 e'^3 gis'^1 b'^3 d''^2 \bar "|"
    e''^3 d''^2 b'^3 gis'^1 e'^3 d'^2 \clef bass b^4 gis^1 e^4 d^2 b,^1_4 gis,^4_1 \bar "||"
    \break

    % 5.6
    \clef bass \key e \major
    \textMark \markup \italic "6.  E   ·   Subdominant six-four"
    e,4^1_4 a,^4_2 cis^1_1 e^4 a^2 \clef treble cis'^1 e'^3 a'^2 cis''^1 \bar "|"
    e''^3 cis''^1 a'^2 e'^3 cis'^1 \clef bass a^2 e^4 cis^1 a,^4_2 \bar "||"
    \break

    % 5.7
    \clef bass \key e \major
    \textMark \markup \italic "7.  E   ·   Minor subdominant six-four"
    e,4^1 a,^4 c^1 e^4 a^2 \clef treble c'^1 e'^3 a'^2 c''^1 \bar "|"
    e''^3 c''^1 a'^2 e'^3 c'^1 \clef bass a^2 e^4 c^1 a,^4_2 \bar "||"
    \break

    % 5.8
    \clef bass \key e \major
    \textMark \markup \italic "8.  E with Four-three Suspension"
    e,4^1_\markup \fontsize #-3 \bold \center-column { "4" "IV" } a,^1_1 b,^2 e^1_\markup \fontsize #-3 \bold "III" a^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" b^1 \clef treble e'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" a'^3 b'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    e''^3 b'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } a'^3 e'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass b^1_\markup \fontsize #-3 \bold "II" a^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e^1_\markup \fontsize #-3 \bold "III" b,^2_\markup \fontsize #-3 \bold "IV" a,^1 \bar "||"
    \break

    % 5.9
    \clef bass \key e \major
    \textMark \markup \italic "9.  E   ·   Major"
    e,4^1_1 gis,^1_4 b,^4_1 e^2_4 gis^1_1 b^3_4 \clef treble e'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } gis'^1_2 b'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    e''^2_3 b'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } gis'^1_2 e'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass b^3_4 gis^1_1 e^2_4 b,^4_1 gis,^1_4 \bar "||"
    \break

    % 5.10
    \clef bass \key f \major
    \textMark \markup \italic "10.  Dominant Seventh of F"
    e,4^1 g,^4 bes,^2 c^3 e^1 g^3 bes^2 \clef treble c'^3 e'^1 g'^3 bes'^2 c''^3 \bar "|"
    e''^1 c''^3 bes'^2 g'^3 e'^1 c'^3 \clef bass bes^2 g^3 e^1 c^3 bes,^2 g,^4_3 \bar "||"
  }
}
