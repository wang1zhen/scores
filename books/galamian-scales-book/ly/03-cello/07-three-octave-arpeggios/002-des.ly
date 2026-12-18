\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 2.1
    \clef bass \key des \major
    \textMark \markup \italic "1.  D♭   ·   Minor"
    des,4^1_1 fes,^1_4 aes,^4_1 des^2_4 fes^1_1 aes^3_4 \clef treble des'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fes'^1_2 aes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    des''^2_3 aes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fes'^1_2 des'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass aes^3_4 fes^1_1 des^2_4 aes,^4_1 fes,^1_4 \bar "||"
    \break

    % 2.2
    \clef bass \key des \major
    \textMark \markup \italic "2.  D♭   ·   Flat submediant six"
    des,4^1 fes,^4 beses,^2 des^1 fes^4 beses^2 \clef treble des'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } fes'^3_2 beses'^2_1 \bar "|"
    des''^4_3 beses'^2_1 fes'^3_2 des'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass beses^2 fes^4 des^1 beses,^2 fes,^4 \bar "||"
    \break

    % 2.3
    \clef bass \key des \major
    \textMark \markup \italic "3.  D♭   ·   Augmented"
    des,4^1 f,^4 a,^1 des^4 f^1 a^4 \clef treble des'^1 f'^4 a'^1 \bar "|"
    des''^3 a'^1 f'^4 des'^1 \clef bass a^4 f^1 des^4 a,^1 f,^4 \bar "||"
    \break

    % 2.4
    \clef bass \key des \major
    \textMark \markup \italic "4.  D♭   ·   Relative minor six"
    des,4^1 f,^4 bes,^2 des^1 f^4 bes^2 \clef treble des'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^3_2 bes'^2_1 \bar "|"
    des''^4_3 bes'^2_1 f'^3_2 des'^1_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass bes^2 f^4 des^1 bes,^2 f,^4 \bar "||"
    \break

    % 2.5
    \clef bass \key des \major
    \textMark \markup \italic "5.  Dominant Seventh of G♭"
    des,4^1 f,^4 aes,^1 ces^2 des^4 f^1_\markup \fontsize #-3 \bold "II" aes^4 \clef treble ces'^2 des'^4 f'^1_\markup \fontsize #-3 \bold "I" aes'^4 ces''^2 \bar "|"
    des''^3 ces''^2 aes'^4 f'^1 des'^4 ces'^2 \clef bass aes^4 f^1 des^4 ces^2 aes,^1 f,^4 \bar "||"
    \break

    % 2.6
    \clef bass \key des \major
    \textMark \markup \italic "6.  D♭   ·   Subdominant six-four"
    des,4^1 ges,^4 bes,^1 des^4 ges^2 bes^1 \clef treble des'^4 ges'^2 bes'^1 \bar "|"
    des''^3 bes'^1 ges'^2 des'^4 \clef bass bes^1 ges^2 des^4 bes,^1 ges,^4 \bar "||"
    \break

    % 2.7
    \clef bass \key des \major
    \textMark \markup \italic "7.  D♭   ·   Minor subdominant six-four"
    des,4^1 ges,^4 beses,^1 des^4 ges^2 beses^1 \clef treble des'^4 ges'^2 beses'^1 \bar "|"
    des''^3 beses'^1 ges'^2 des'^4 \clef bass beses^1 ges^2 des^4 beses,^1 ges,^4 \bar "||"
    \break

    % 2.8
    \clef bass \key des \major
    \textMark \markup \italic "8.  D♭ with Four-three Suspension"
    des,4^1 ges,^1 aes,^2 des^1_\markup \fontsize #-3 \bold "III" ges^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "II" aes^1 \clef treble des'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" }_\markup \fontsize #-3 \bold "I" ges'^3 aes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    des''^3 aes'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } ges'^3 des'^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass aes^1_\markup \fontsize #-3 \bold "II" ges^\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } des^1_\markup \fontsize #-3 \bold "III" aes,^2_\markup \fontsize #-3 \bold "IV" ges,^1 \bar "||"
    \break

    % 2.9
    \clef bass \key des \major
    \textMark \markup \italic "9.  D♭   ·   Major"
    des,4^1_1 f,^1_4 aes,^4_1 des^2_4 f^1_1 aes^3_4 \clef treble des'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^1_2 aes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \bar "|"
    des''^2_3 aes'^3_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } f'^1_2 des'^2_\markup \fontsize #-3 \bold \center-column { \fontsize #5 \musicglyph "scripts.thumb" } \clef bass aes^3_4 f^1_1 des^2_4 aes,^4_1 f,^1_4 \bar "||"
    \break

    % 2.10
    \clef bass \key d \major
    \textMark \markup \italic "10.  Dominant Seventh of D"
    cis,4^1 e,^4 g,^2 a,^4 cis^1 e^4 g^2 a^3 \clef treble cis'^1 e'^3 g'^2 a'^3 \bar "|"
    cis''^1 a'^3 g'^2 e'^3 cis'^1 \clef bass a^3 g^2 e^4 cis^1 a,^4 g,^2 e,^4_3 \bar "||"
  }
}
