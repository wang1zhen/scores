\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 12.1
    \clef bass \key b \major
    \textMark \markup \italic "1.  B   ·   Minor"
    b,4^\markup \fontsize #-3 \bold \center-column { "IV" "2" }_\markup \fontsize #-3 \bold \center-column { "1" "IV" } d^1_3 fis^3_\markup \fontsize #-3 \bold \center-column { "1" "III" } b^\markup \fontsize #-3 \bold \center-column { "III" "2" }_3 \clef treble d'^1_\markup \fontsize #-3 \bold \center-column { "1" "II" } fis'^3_3 b'^\markup \fontsize #-3 \bold \center-column { "II" "2" }_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d''^1_2 fis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" "I" } \bar "|"
    b''^\markup \fontsize #-3 \bold \center-column { "I" "2" }_3 fis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d''^1_2 b'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^3_3 d'^1_1 \clef bass b^2_3 fis^3_1 d^1_3 \bar "||"
    \break

    % 12.2
    \clef bass \key b \major
    \textMark \markup \italic "2.  B   ·   Flat submediant six"
    b,4^1 d^3 g^2 b^1 \clef treble d'^3 g'^2 b'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d''^3_2 g''^2_1 \bar "|"
    b''^4_3 g''^2_1 d''^3_2 b'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } g'^2 d'^3 \clef bass b^1 g^2 d^3 \bar "||"
    \break

    % 12.3
    \clef bass \key b \major
    \textMark \markup \italic "3.  B   ·   Augmented"
    b,4^1_\markup \fontsize #-3 \bold "IV" dis^3 fisis^1_\markup \fontsize #-3 \bold "III" b^3 \clef treble dis'^1_\markup \fontsize #-3 \bold "II" fisis'^3 b'^1 dis''^3 fisis''^1_\markup \fontsize #-3 \bold "I" \bar "|"
    b''^3 fisis''^1 dis''^3 b'^1 fisis'^3 dis'^1 \clef bass b^3 fisis^1 dis^3 \bar "||"
    \break

    % 12.4
    \clef bass \key b \major
    \textMark \markup \italic "4.  B   ·   Relative minor six"
    b,4^1_\markup \fontsize #-3 \bold "IV" dis^3 gis^2_\markup \fontsize #-3 \bold "III" b^1 \clef treble dis'^3 gis'^2_\markup \fontsize #-3 \bold "II" b'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } dis''^3_2 gis''^2_\markup \fontsize #-3 \bold \center-column { "1" "I" } \bar "|"
    b''^4_3 gis''^2_1 dis''^3_2 b'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } gis'^2 dis'^3 \clef bass b^1 gis^2 dis^3 \bar "||"
    \break

    % 12.5
    \clef bass \key b \major
    \textMark \markup \italic "5.  Dominant Seventh of E"
    b,4^4_\markup \fontsize #-3 \bold "IV" dis^1_\markup \fontsize #-3 \bold "III" fis^4 a^2 b^3 \clef treble dis'^1_\markup \fontsize #-3 \bold "II" fis'^3 a'^2 b'^3 dis''^1_\markup \fontsize #-3 \bold "I" fis''^3 a''^2 \bar "|"
    b''^3 a''^2 fis''^3 dis''^1 b'^3_\markup \fontsize #-3 \bold "II" a'^2 fis'^3 dis'^1_\markup \fontsize #-3 \bold "III" \clef bass b^3 a^2 fis^4 dis^1 \bar "||"
    \break

    % 12.6
    \clef bass \key b \major
    \textMark \markup \italic "6.  B   ·   Subdominant six-four"
    b,4^4 e^2 gis^1 b^3 \clef treble e'^2 gis'^1 b'^3 e''^2 gis''^1 \bar "|"
    b''^3 gis''^1 e''^2 b'^3 gis'^1 e'^2 \clef bass b^3 gis^1 e^2 \bar "||"
    \break

    % 12.7
    \clef bass \key b \major
    \textMark \markup \italic "7.  B   ·   Minor subdominant six-four"
    b,4^4 e^2 g^1 b^3 \clef treble e'^2 g'^1 b'^3 e''^2 g''^1 \bar "|"
    b''^3 g''^1 e''^2 b'^3 g'^1 e'^2 \clef bass b^3 g^1 e^2 \bar "||"
    \break

    % 12.8
    \clef bass \key b \major
    \textMark \markup \italic "8.  B with Four-three Suspension"
    b,4^4_\markup \fontsize #-3 \bold "IV" e^1 fis^2 b^1_\markup \fontsize #-3 \bold "III" \clef treble e'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" fis'^1 b'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" e''^3 fis''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    b''^3 fis''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e''^3 b'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^1_\markup \fontsize #-3 \bold "II" e'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass b^1_\markup \fontsize #-3 \bold "III" fis^2_\markup \fontsize #-3 \bold "IV" e^1 \bar "||"
    \break

    % 12.9
    \clef bass \key b \major
    \textMark \markup \italic "9.  B   ·   Major"
    b,4^1_1 dis^1_3 fis^3_1 b^2_3 \clef treble dis'^1_1 fis'^3_3 b'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } dis''^1_2 fis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    b''^2_3 fis''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } dis''^1_2 b'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fis'^3_3 dis'^1_1 \clef bass b^2_3 fis^3_1 dis^1_3 \bar "||"
    \break

    % 12.10
    \clef bass \key c \major
    \textMark \markup \italic "10.  Dominant Seventh of C"
    b,4^1_\markup \fontsize #-3 \bold "IV" d^3 f^2 g^3 b^1 \clef treble d'^3 f'^2 g'^3 b'^1 d''^3 f''^2 g''^3 \bar "|"
    b''^1 g''^3 f''^2 d''^3 b'^1 g'^3 f'^2 d'^3 \clef bass b^1 g^3 f^2 d^3 \bar "|"
    \once \override NoteHead.duration-log = #0 c1^2 \bar "|."
  }
}
