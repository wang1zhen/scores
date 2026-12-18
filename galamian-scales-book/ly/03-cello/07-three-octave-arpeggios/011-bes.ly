\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 11.1
    \clef bass \key bes \major
    \textMark \markup \italic "1.  B♭   ·   Minor"
    bes,4^\markup \fontsize #-3 \bold \center-column { "IV" "2" }_\markup \fontsize #-3 \bold \center-column { "1" "IV" } des^1_3 f^3_\markup \fontsize #-3 \bold \center-column { "1" "III" } bes^\markup \fontsize #-3 \bold \center-column { "III" "2" }_3 \clef treble des'^1_\markup \fontsize #-3 \bold \center-column { "1" "II" } f'^3_3 bes'^\markup \fontsize #-3 \bold \center-column { "II" "2" }_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } des''^1_2 f''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" "I" } \bar "|"
    bes''^\markup \fontsize #-3 \bold \center-column { "I" "2" }_3 f''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } des''^1_2 bes'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^3_3 des'^1_1 \clef bass bes^2_3 f^3_1 des^1_3 \bar "||"
    \break

    % 11.2
    \clef bass \key bes \major
    \textMark \markup \italic "2.  B♭   ·   Flat submediant six"
    bes,4^1 des^3 ges^2 bes^1 \clef treble des'^3 ges'^2 bes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } des''^3_2 ges''^2_1 \bar "|"
    bes''^4_3 ges''^2_1 des''^3_2 bes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ges'^2 des'^3 \clef bass bes^1 ges^2 des^3 \bar "||"
    \break

    % 11.3
    \clef bass \key bes \major
    \textMark \markup \italic "3.  B♭   ·   Augmented"
    bes,4^1_\markup \fontsize #-3 \bold "IV" d^3 fis^1_\markup \fontsize #-3 \bold "III" bes^3 \clef treble d'^1_\markup \fontsize #-3 \bold "II" fis'^3 bes'^1 d''^3 fis''^1_\markup \fontsize #-3 \bold "I" \bar "|"
    bes''^3 fis''^1 d''^3 bes'^1 fis'^3 d'^1 \clef bass bes^3 fis^1 d^3 \bar "||"
    \break

    % 11.4
    \clef bass \key bes \major
    \textMark \markup \italic "4.  B♭   ·   Relative minor six"
    bes,4^1_\markup \fontsize #-3 \bold "IV" d^3 g^2_\markup \fontsize #-3 \bold "III" bes^1 \clef treble d'^3 g'^2_\markup \fontsize #-3 \bold "II" bes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d''^3_2 g''^2_\markup \fontsize #-3 \bold \center-column { "1" "I" } \bar "|"
    bes''^4_3 g''^2_1 d''^3_2 bes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^2 d'^3 \clef bass bes^1 g^2 d^3 \bar "||"
    \break

    % 11.5
    \clef bass \key bes \major
    \textMark \markup \italic "5.  Dominant Seventh of E♭"
    bes,4^4_\markup \fontsize #-3 \bold "IV" d^1_\markup \fontsize #-3 \bold "III" f^4 aes^2 bes^3 \clef treble d'^1_\markup \fontsize #-3 \bold "II" f'^3 aes'^2 bes'^3 d''^1_\markup \fontsize #-3 \bold "I" f''^3 aes''^2 \bar "|"
    bes''^3 aes''^2 f''^3 d''^1 bes'^3_\markup \fontsize #-3 \bold "II" aes'^2 f'^3 d'^1_\markup \fontsize #-3 \bold "III" \clef bass bes^3 aes^2 f^4 d^1 \bar "||"
    \break

    % 11.6
    \clef bass \key bes \major
    \textMark \markup \italic "6.  B♭   ·   Subdominant six-four"
    bes,4^4 ees^2 g^1 bes^3 \clef treble ees'^2 g'^1 bes'^3 ees''^2 g''^1 \bar "|"
    bes''^3 g''^1 ees''^2 bes'^3 g'^1 ees'^2 \clef bass bes^3 g^1 ees^2 \bar "||"
    \break

    % 11.7
    \clef bass \key bes \major
    \textMark \markup \italic "7.  B♭   ·   Minor subdominant six-four"
    bes,4^4 ees^2 ges^1 bes^3 \clef treble ees'^2 ges'^1 bes'^3 ees''^2 ges''^1 \bar "|"
    bes''^3 ges''^1 ees''^2 bes'^3 ges'^1 ees'^2 \clef bass bes^3 ges^1 ees^2 \bar "||"
    \break

    % 11.8
    \clef bass \key bes \major
    \textMark \markup \italic "8.  B♭ with Four-three Suspension"
    bes,4^4_\markup \fontsize #-3 \bold "IV" ees^1 f^2 bes^1_\markup \fontsize #-3 \bold "III" \clef treble ees'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" f'^1 bes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" ees''^3 f''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    bes''^3 f''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees''^3 bes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^1_\markup \fontsize #-3 \bold "II" ees'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass bes^1_\markup \fontsize #-3 \bold "III" f^2_\markup \fontsize #-3 \bold "IV" ees^1 \bar "||"
    \break

    % 11.9
    \clef bass \key bes \major
    \textMark \markup \italic "9.  B♭   ·   Major"
    bes,4^1_1 d^1_3 f^3_1 bes^2_3 \clef treble d'^1_1 f'^3_3 bes'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d''^1_2 f''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    bes''^2_3 f''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d''^1_2 bes'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^3_3 d'^1_1 \clef bass bes^2_3 f^3_1 d^1_3 \bar "||"
    \break

    % 11.10
    \clef bass \key b \major
    \textMark \markup \italic "10.  Dominant Seventh of B"
    ais,4^1_\markup \fontsize #-3 \bold "IV" cis^3 e^2 fis^3 ais^1 \clef treble cis'^3 e'^2 fis'^3 ais'^1 cis''^3 e''^2 fis''^3 \bar "|"
    ais''^1 fis''^3 e''^2 cis''^3 ais'^1 fis'^3 e'^2 cis'^3 \clef bass ais^1 fis^3 e^2 cis^3 \bar "||"
  }
}
