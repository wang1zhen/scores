\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 10.1
    \clef bass \key a \major
    \textMark \markup \italic "1.  A   ·   Minor"
    a,4^\markup \fontsize #-3 \bold \center-column { "IV" "2" }_\markup \fontsize #-3 \bold \center-column { "1" "IV" } c^1_3 e^3_\markup \fontsize #-3 \bold \center-column { "1" "III" } a^\markup \fontsize #-3 \bold \center-column { "III" "2" }_3 \clef treble c'^1_\markup \fontsize #-3 \bold \center-column { "1" "II" } e'^3_3 a'^\markup \fontsize #-3 \bold \center-column { "II" "2" }_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c''^1_2 e''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" "I" } \bar "|"
    a''^\markup \fontsize #-3 \bold \center-column { "I" "2" }_3 e''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c''^1_2 a'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e'^3_3 c'^1_1 \clef bass a^2_3 e^3_1 c^1_3 \bar "||"
    \break

    % 10.2
    \clef bass \key a \major
    \textMark \markup \italic "2.  A   ·   Flat submediant six"
    a,4^1 c^3 f^2 a^1 \clef treble c'^3 f'^2 a'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c''^3_2 f''^2_1 \bar "|"
    a''^4_3 f''^2_1 c''^3_2 a'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^2 c'^3 \clef bass a^1 f^2 c^3 \bar "||"
    \break

    % 10.3
    \clef bass \key a \major
    \textMark \markup \italic "3.  A   ·   Augmented"
    a,4^1_\markup \fontsize #-3 \bold "IV" cis^3 eis^1_\markup \fontsize #-3 \bold "III" a^3 \clef treble cis'^1_\markup \fontsize #-3 \bold "II" eis'^3 a'^1 cis''^3 eis''^1_\markup \fontsize #-3 \bold "I" \bar "|"
    a''^3 eis''^1 cis''^3 a'^1 eis'^3 cis'^1 \clef bass a^3 eis^1 cis^3 \bar "||"
    \break

    % 10.4
    \clef bass \key a \major
    \textMark \markup \italic "4.  A   ·   Relative minor six"
    a,4^1_\markup \fontsize #-3 \bold "IV" cis^3 fis^2_\markup \fontsize #-3 \bold "III" a^1 \clef treble cis'^3 fis'^2_\markup \fontsize #-3 \bold "II" a'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } cis''^3_2 fis''^2_\markup \fontsize #-3 \bold \center-column { "1" "I" } \bar "|"
    a''^4_3 fis''^2_1 cis''^3_2 a'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^2 cis'^3 \clef bass a^1 fis^2 cis^3 \bar "||"
    \break

    % 10.5
    \clef bass \key a \major
    \textMark \markup \italic "5.  Dominant Seventh of D"
    a,4^4_\markup \fontsize #-3 \bold "IV" cis^1_\markup \fontsize #-3 \bold "III" e^4 g^2 a^3 \clef treble cis'^1_\markup \fontsize #-3 \bold "II" e'^3 g'^2 a'^3 cis''^1_\markup \fontsize #-3 \bold "I" e''^3 g''^2 \bar "|"
    a''^3 g''^2 e''^3 cis''^1 a'^3_\markup \fontsize #-3 \bold "II" g'^2 e'^3 cis'^1_\markup \fontsize #-3 \bold "III" \clef bass a^3 g^2 e^4 cis^1 \bar "||"
    \break

    % 10.6
    \clef bass \key a \major
    \textMark \markup \italic "6.  A   ·   Subdominant six-four"
    a,4^4 d^2 fis^1 a^3 \clef treble d'^2 fis'^1 a'^3 d''^2 fis''^1 \bar "|"
    a''^3 fis''^1 d''^2 a'^3 fis'^1 d'^2 \clef bass a^3 fis^1 d^2 \bar "||"
    \break

    % 10.7
    \clef bass \key a \major
    \textMark \markup \italic "7.  A   ·   Minor subdominant six-four"
    a,4^4 d^2 f^1 a^3 \clef treble d'^2 f'^1 a'^3 d''^2 f''^1 \bar "|"
    a''^3 f''^1 d''^2 a'^3 f'^1 d'^2 \clef bass a^3 f^1 d^2 \bar "||"
    \break

    % 10.8
    \clef bass \key a \major
    \textMark \markup \italic "8.  A with Four-three Suspension"
    a,4^4_\markup \fontsize #-3 \bold "IV" d^1 e^2 a^1_\markup \fontsize #-3 \bold "III" \clef treble d'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" e'^1 a'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" d''^3 e''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    a''^3 e''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d''^3 a'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e'^1_\markup \fontsize #-3 \bold "II" d'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass a^1_\markup \fontsize #-3 \bold "III" e^2_\markup \fontsize #-3 \bold "IV" d^1 \bar "||"
    \break

    % 10.9
    \clef bass \key a \major
    \textMark \markup \italic "9.  A   ·   Major"
    a,4^1_1 cis^1_3 e^3_1 a^2_3 \clef treble cis'^1_1 e'^3_3 a'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } cis''^1_2 e''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    a''^2_3 e''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } cis''^1_2 a'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e'^3_3 cis'^1_1 \clef bass a^2_3 e^3_1 cis^1_3 \bar "||"
    \break

    % 10.10
    \clef bass \key bes \major
    \textMark \markup \italic "10.  Dominant Seventh of B♭"
    a,4^1 c^3 ees^2 f^3 a^1 \clef treble c'^3 ees'^2 f'^3 a'^1 c''^3 ees''^2 f''^3 \bar "|"
    a''^1 f''^3 ees''^2 c''^3 a'^1 f'^3 ees'^2 c'^3 \clef bass a^1 f^3 ees^2 c^3 \bar "||"
  }
}
