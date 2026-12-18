\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 8.1
    \clef bass \key g \major
    \textMark \markup \italic "1.  G   ·   Minor"
    g,4^2_1 bes,^1_4 d^3_1 g^2_3 bes^1_1 \clef treble d'^3_3 g'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } bes'^1_2 d''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    g''^2_3 d''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } bes'^1_2 g'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d'^3_3 \clef bass bes^1_1 g^2_3 d^3_1 bes,^1_4 \bar "||"
    \break

    % 8.2
    \clef bass \key g \major
    \textMark \markup \italic "2.  G   ·   Flat submediant six"
    g,4^1 bes,^4 ees^2 g^1 bes^3 \clef treble ees'^2 g'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } bes'^3_2 ees''^2_1 \bar "|"
    g''^4_3 ees''^2_1 bes'^3_2 g'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees'^2 \clef bass bes^3 g^1 ees^2 bes,^4 \bar "||"
    \break

    % 8.3
    \clef bass \key g \major
    \textMark \markup \italic "3.  G   ·   Augmented"
    g,4^1 b,^4 dis^1 g^3 b^1 \clef treble dis'^3 g'^1 b'^3 dis''^1 \bar "|"
    g''^3 dis''^1 b'^3 g'^1 dis'^3 \clef bass b^1 g^3 dis^1 b,^4 \bar "||"
    \break

    % 8.4
    \clef bass \key g \major
    \textMark \markup \italic "4.  G   ·   Relative minor six"
    g,4^1 b,^4 e^2 g^1 b^3 \clef treble e'^2 g'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } b'^3_2 e''^2_1 \bar "|"
    g''^4_3 e''^2_1 b'^3_2 g'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } e'^2 \clef bass b^3 g^1 e^2 b,^4 \bar "||"
    \break

    % 8.5
    \clef bass \key g \major
    \textMark \markup \italic "5.  Dominant Seventh of C"
    g,4^4_\markup \fontsize #-3 \bold "IV" b,^1_\markup \fontsize #-3 \bold "III" d^4 f^2 g^3 b^1_\markup \fontsize #-3 \bold "II" \clef treble d'^3 f'^2 g'^3 b'^1_\markup \fontsize #-3 \bold "I" d''^3 f''^2 \bar "|"
    g''^3 f''^2 d''^3 b'^1 g'^3 f'^2 d'^3 \clef bass b^1 g^3 f^2 d^4 b,^1 \bar "||"
    \break

    % 8.6
    \clef bass \key g \major
    \textMark \markup \italic "6.  G   ·   Subdominant six-four"
    g,4^4 c^2 e^1 g^3 \clef treble c'^2 e'^1 g'^3 c''^2 e''^1 \bar "|"
    g''^3 e''^1 c''^2 g'^3 e'^1 c'^2 \clef bass g^3 e^1 c^2 \bar "||"
    \break

    % 8.7
    \clef bass \key g \major
    \textMark \markup \italic "7.  G   ·   Minor subdominant six-four"
    g,4^4 c^2 ees^1 g^3 \clef treble c'^2 ees'^1 g'^3 c''^2 ees''^1 \bar "|"
    g''^3 ees''^1 c''^2 g'^3 ees'^1 c'^2 \clef bass g^3 ees^1 c^2 \bar "||"
    \break

    % 8.8
    \clef bass \key g \major
    \textMark \markup \italic "8.  G with Four-three Suspension"
    g,4^4_\markup \fontsize #-3 \bold "IV" c^1 d^2 g^1_\markup \fontsize #-3 \bold "III" \clef treble c'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" d'^1 g'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" c''^3 d''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    g''^3 d''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c''^3 g'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d'^1_\markup \fontsize #-3 \bold "II" c'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass g^1_\markup \fontsize #-3 \bold "III" d^2_\markup \fontsize #-3 \bold "IV" c^1 \bar "||"
    \break

    % 8.9
    \clef bass \key g \major
    \textMark \markup \italic "9.  G   ·   Major"
    g,4^1_1 b,^1_4 d^3_1 g^2_3 b^1_1 \clef treble d'^3_3 g'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } b'^1_2 d''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    g''^2_3 d''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } b'^1_2 g'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } d'^3_3 \clef bass b^1_1 g^2_3 d^3_1 b,^1_4 \bar "||"
    \break

    % 8.10
    \clef bass \key aes \major
    \textMark \markup \italic "10.  Dominant Seventh of A♭"
    g,4^1 bes,^4 des^2 ees^3 g^1 bes^3 \clef treble des'^2 ees'^3 g'^1 bes'^3 des''^2 ees''^3 \bar "|"
    g''^1 ees''^3 des''^2 bes'^3 g'^1 ees'^3 des'^2 \clef bass bes^3 g^1 ees^3 des^2 bes,^4_3 \bar "||"
  }
}
