\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 9.1
    \clef bass \key aes \major
    \textMark \markup \italic "1.  A♭   ·   Minor"
    aes,4^2_1 ces^1_4 ees^3_1 aes^2_3 \clef treble ces'^1_1 ees'^3_3 aes'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ces''^1_2 ees''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    aes''^2_3 ees''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ces''^1_2 aes'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees'^3_3 ces'^1_1 \clef bass aes^2_3 ees^3_1 ces^1_4 \bar "||"
    \break

    % 9.2
    \clef bass \key aes \major
    \textMark \markup \italic "2.  A♭   ·   Flat submediant six"
    aes,4^1 ces^3 fes^2 aes^1 \clef treble ces'^3 fes'^2 aes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ces''^3_2 fes''^2_1 \bar "|"
    aes''^4_3 fes''^2_1 ces''^3_2 aes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fes'^2 ces'^3 \clef bass aes^1 fes^2 ces^3 \bar "||"
    \break

    % 9.3
    \clef bass \key aes \major
    \textMark \markup \italic "3.  A♭   ·   Augmented"
    aes,4^1_\markup \fontsize #-3 \bold "IV" c^3 e^1_\markup \fontsize #-3 \bold "III" aes^3 \clef treble c'^1_\markup \fontsize #-3 \bold "II" e'^3 aes'^1 c''^3 e''^1_\markup \fontsize #-3 \bold "I" \bar "|"
    aes''^3 e''^1 c''^3 aes'^1 e'^3 c'^1 \clef bass aes^3 e^1 c^3 \bar "||"
    \break

    % 9.4
    \clef bass \key aes \major
    \textMark \markup \italic "4.  A♭   ·   Relative minor six"
    aes,4^1_\markup \fontsize #-3 \bold "IV" c^3 f^2_\markup \fontsize #-3 \bold "III" aes^1 \clef treble c'^3 f'^2_\markup \fontsize #-3 \bold "II" aes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c''^3_2 f''^2_\markup \fontsize #-3 \bold \center-column { "1" "I" } \bar "|"
    aes''^4_3 f''^2_1 c''^3_2 aes'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^2 c'^3 \clef bass aes^1 f^2 c^3 \bar "||"
    \break

    % 9.5
    \clef bass \key aes \major
    \textMark \markup \italic "5.  Dominant Seventh of D♭"
    aes,4^4_\markup \fontsize #-3 \bold "IV" c^1_\markup \fontsize #-3 \bold "III" ees^4 ges^2 aes^3 \clef treble c'^1_\markup \fontsize #-3 \bold "II" ees'^3 ges'^2 aes'^3 c''^1_\markup \fontsize #-3 \bold "I" ees''^3 ges''^2 \bar "|"
    aes''^3 ges''^2 ees''^3 c''^1 aes'^3_\markup \fontsize #-3 \bold "II" ges'^2 ees'^3 c'^1_\markup \fontsize #-3 \bold "III" \clef bass aes^3 ges^2 ees^4 c^1 \bar "||"
    \break

    % 9.6
    \clef bass \key aes \major
    \textMark \markup \italic "6.  A♭   ·   Subdominant six-four"
    aes,4^4 des^2 f^1 aes^3 \clef treble des'^2 f'^1 aes'^3 des''^2 f''^1 \bar "|"
    aes''^3 f''^1 des''^2 aes'^3 f'^1 des'^2 \clef bass aes^3 f^1 des^2 \bar "||"
    \break

    % 9.7
    \clef bass \key aes \major
    \textMark \markup \italic "7.  A♭   ·   Minor subdominant six-four"
    aes,4^4 des^2 fes^1 aes^3 \clef treble des'^2 fes'^1 aes'^3 des''^2 fes''^1 \bar "|"
    aes''^3 fes''^1 des''^2 aes'^3 fes'^1 des'^2 \clef bass aes^3 fes^1 des^2 \bar "||"
    \break

    % 9.8
    \clef bass \key aes \major
    \textMark \markup \italic "8.  A♭ with Four-three Suspension"
    aes,4^4_\markup \fontsize #-3 \bold "IV" des^1 ees^2 aes^1_\markup \fontsize #-3 \bold "III" \clef treble des'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" ees'^1 aes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" des''^3 ees''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    aes''^3 ees''^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } des''^3 aes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees'^1_\markup \fontsize #-3 \bold "II" des'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass aes^1_\markup \fontsize #-3 \bold "III" ees^2_\markup \fontsize #-3 \bold "IV" des^1 \bar "||"
    \break

    % 9.9
    \clef bass \key aes \major
    \textMark \markup \italic "9.  A♭   ·   Major"
    aes,4^1_1 c^1_3 ees^3_1 aes^2_3 \clef treble c'^1_1 ees'^3_3 aes'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c''^1_2 ees''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    aes''^2_3 ees''^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } c''^1_2 aes'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ees'^3_3 c'^1_1 \clef bass aes^2_3 ees^3_1 c^1_3 \bar "||"
    \break

    % 9.10
    \clef bass \key a \major
    \textMark \markup \italic "10.  Dominant Seventh of A"
    gis,4^1_\markup \fontsize #-3 \bold "IV" b,^4 d^2 e^3 gis^1 b^3 \clef treble d'^2 e'^3 gis'^1 b'^3 d''^2 e''^3 \bar "|"
    gis''^1 e''^3 d''^2 b'^3 gis'^1 e'^3 d'^2 \clef bass b^3 gis^1 e^3 d^2 b,^4_3 \bar "||"
  }
}
