\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 9.1
    \clef treble \key ees \major
    \textMark \markup \italic "1.  E♭   ·   Minor"
    ees'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } ges'_1 bes' ees'' ges''_1 bes''^2 \ottava #1 ees''' ges'''^1_1 bes''' \bar "|"
    ees'''' bes''' ges''' ees'''^3_4 \ottava #0 bes'' ges'' ees'' bes'_1 ges' \bar "||"
    \break

    % 9.2
    \clef treble \key ees \major
    \textMark \markup \italic "2.  E♭   ·   Flat submediant six"
    ees'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } ges'_1 ces'' ees'' ges''_1 ces''' \ottava #1 ees''' ges'''^1_1 ces''''^3_3 \bar "|"
    ees'''' ces'''' ges''' ees'''^3_4 \ottava #0 ces''' ges'' ees''_2 ces'' ges' \bar "||"
    \break

    % 9.3
    \clef treble \key ees \major
    \textMark \markup \italic "3.  E♭   ·   Augmented"
    ees'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } g'_1 b'^\markup \fontsize #-3 \bold "(2)"_4 ees''^4_\markup \fontsize #-3 \bold \center-column { "2" "A" } g''_1 b''^\markup \fontsize #-3 \bold \center-column { "E" "1" }_4 \ottava #1 ees'''_2 g'''^1_\markup \fontsize #-3 \bold \center-column { "1" "E" } b'''^3_3 \bar "|"
    ees''''^4_4 b''' g''' ees'''^3_2 \ottava #0 b''^1_4 g''^2_\markup \fontsize #-3 \bold \center-column { "1" "A" } ees''_2 b'_4 g'_1 \bar "||"
    \break

    % 9.4
    \clef treble \key ees \major
    \textMark \markup \italic "4.  E♭   ·   Relative minor six"
    ees'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } g'_1 c'' ees'' g''_1 c''' \ottava #1 ees''' g'''^1_1 c''''^3_3 \bar "|"
    ees'''' c'''' g''' ees'''^3_4 \ottava #0 c''' g'' ees''_2 c'' g' \bar "||"
    \break

    % 9.5
    \clef treble \key ees \major
    \textMark \markup \italic "5.  E♭   ·   Dominant seventh"
    ees'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_1 g'_1 des''^2_4 ees''^4_2 g''_1 des'''^\markup \fontsize #-3 \bold \center-column { "E" "1" }_4 \ottava #1 ees'''_\markup \fontsize #-3 \bold \center-column { "2" "E" } g'''^1_1 des''''^3_3 \bar "|"
    ees'''' des'''' g'''^1_1 ees'''_2 \ottava #0 des'''^2_4 g''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_1 ees''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_\markup \fontsize #-3 \bold \center-column { "2" "A" } des''_4 g'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_3 \bar "||"
    \break

    % 9.6
    \clef treble \key ees \major
    \textMark \markup \italic "6.  E♭   ·   Subdominant six-four"
    ees'4^1_\markup \fontsize #-3 \bold \center-column { "1" "D" } aes'_1 c'' ees''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } aes''_\markup \fontsize #-3 \bold \center-column { "1" "(4)" } c''' \ottava #1 ees''' aes'''^1_1 c'''' \bar "|"
    ees'''' c'''' aes''' ees'''^3_4 \ottava #0 c''' aes'' ees'' c'' aes' \bar "||"
    \break

    % 9.7
    \clef treble \key ees \major
    \textMark \markup \italic "7.  E♭   ·   Minor subdominant six-four"
    ees'4^1_\markup \fontsize #-3 \bold \center-column { "1" "(2)" } aes'_1 ces'' ees''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } aes''_\markup \fontsize #-3 \bold \center-column { "1" "(4)" } ces''' \ottava #1 ees''' aes'''^1_1 ces'''' \bar "|"
    ees'''' ces'''' aes''' ees'''^3_4 \ottava #0 ces''' aes'' ees'' ces'' aes' \bar "||"
    \break

    % 9.8
    \clef treble \key ees \major
    \textMark \markup \italic "8.  E♭   ·   4–3 suspension"
    ees'4^1_\markup \fontsize #-3 \bold \center-column { "1" "(2)" } aes'_1 bes' ees'' aes''_\markup \fontsize #-3 \bold \center-column { "1" "(4)" } bes'' \ottava #1 ees''' aes'''^1_1 bes''' \bar "|"
    ees'''' bes''' aes''' ees'''^3_4 \ottava #0 bes'' aes'' ees'' bes' aes' \bar "||"
    \break

    % 9.9
    \clef treble \key ees \major
    \textMark \markup \italic "9.  E♭   ·   Major"
    ees'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } g'_1 bes' ees'' g''_1 bes''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } \ottava #1 ees''' g'''^1_1 bes''' \bar "|"
    ees'''' bes''' g''' ees'''^3_4 \ottava #0 bes'' g'' ees'' bes'_1 g' \bar "||"
    \break

    % 9.10
    \clef treble \key e \major
    \textMark \markup \italic "10.  Diminished seventh of E"
    dis'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } fis'^2 a'_0 dis''_1 fis'' a''_\markup \fontsize #-3 \bold "E" \ottava #1 dis''' fis'''^1_1 a''' \bar "|"
    dis'''' a''' fis''' dis'''^\markup \fontsize #-3 \bold \center-column { "2" \circle "R" }_4 \ottava #0 a'' fis'' dis'' a'_0 fis' \bar "||"
  }
}
