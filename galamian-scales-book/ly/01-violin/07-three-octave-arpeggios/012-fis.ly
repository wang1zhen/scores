\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 12.1
    \clef treble \key fis \major
    \textMark \markup \italic "1.  F♯   ·   Minor"
    fis'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } a'_1 cis'' fis'' a''_1 cis'''^2 \ottava #1 fis''' a'''^1_1 cis''''^2 \bar "|"
    fis''''^3_4 cis'''' a''' fis'''^3_4 \ottava #0 cis''' a'' fis'' cis''_1 a' \bar "||"
    \break

    % 12.2
    \clef treble \key fis \major
    \textMark \markup \italic "2.  F♯   ·   Flat submediant six"
    fis'4^1_1 a'_1 d'' fis'' a''_1 d''' \ottava #1 fis''' a'''^1_1 d''''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_3 \bar "|"
    fis''''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" } d'''' a''' fis'''^3_4 \ottava #0 d''' a'' fis''_2 d'' a' \bar "||"
    \break

    % 12.3
    \clef treble \key fis \major
    \textMark \markup \italic "3.  F♯   ·   Augmented"
    fis'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } ais'_1 cisis''_4 fis''_\markup \fontsize #-3 \bold \center-column { "2" "A" } ais''_1 cisis'''^1_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } \ottava #1 fis'''_\markup \fontsize #-3 \bold \center-column { "2" "E" } ais'''^1_1 cisis''''^2_2 \bar "|"
    fis''''^3_3 cisis'''' ais''' fis'''^3_2 \ottava #0 cisis'''_\markup \fontsize #-3 \bold \center-column { "4" "(3)" "A" } ais''_1 fis''_2 cisis''_\markup \fontsize #-3 \bold \center-column { "4" "D" } ais'_1 \bar "||"
    \break

    % 12.4
    \clef treble \key fis \major
    \textMark \markup \italic "4.  F♯   ·   Relative minor six"
    fis'4^1_1 ais'_1 dis'' fis'' ais''_1 dis''' \ottava #1 fis''' ais'''^1_1 dis''''^\markup \fontsize #-3 \bold \center-column { "(3)" "2" }_3 \bar "|"
    fis''''^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_4 dis'''' ais''' fis'''^3_4 \ottava #0 dis''' ais'' fis''_2 dis'' ais' \bar "||"
    \break

    % 12.5
    \clef treble \key fis \major
    \textMark \markup \italic "5.  F♯   ·   Dominant seventh"
    fis'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } ais'_1 e''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_4 fis''_\markup \fontsize #-3 \bold \center-column { "2" "A" } ais''^\markup \fontsize #-3 \bold \center-column { "A" "1" }_1 e'''^4_4 \ottava #1 fis'''^\markup \fontsize #-3 \bold \center-column { "E" "2" }_2 ais'''^1_1 e''''^2_\markup \fontsize #-3 \bold \center-column { "3" "(2)" } \bar "|"
    fis''''^3_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } e'''' ais'''^1_1 fis''' \ottava #0 e'''^2_\markup \fontsize #-3 \bold \center-column { "2" "A" } ais''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_4 fis''^1_2 e''^\markup \fontsize #-3 \bold \center-column { "D" "3" }_\markup \fontsize #-3 \bold \center-column { "4" "D" } ais'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_1 \bar "||"
    \break

    % 12.6
    \clef treble \key fis \major
    \textMark \markup \italic "6.  F♯   ·   Subdominant six-four"
    fis'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } b'_1 dis'' fis''^2 b''_1 dis''' \ottava #1 fis''' b'''^1_1 dis''''^2_2 \bar "|"
    fis''''^3_3 dis'''' b''' fis'''^3_4 \ottava #0 dis''' b'' fis'' dis''_2 b' \bar "||"
    \break

    % 12.7
    \clef treble \key fis \major
    \textMark \markup \italic "7.  F♯   ·   Minor subdominant six-four"
    fis'4^1_1 b'_1 d'' fis''^2 b''_1 d''' \ottava #1 fis''' b'''^1_1 d''''^2_2 \bar "|"
    fis''''^3_3 d'''' b''' fis'''^3_4 \ottava #0 d''' b'' fis'' d''_2 b' \bar "||"
    \break

    % 12.8
    \clef treble \key fis \major
    \textMark \markup \italic "8.  F♯   ·   4–3 suspension"
    fis'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } b'_1 cis'' fis'' b''_1 cis''' \ottava #1 fis''' b'''^1_1 cis'''' \bar "|"
    fis''''^3_3 cis''''^2_2 b''' fis'''^3_4 \ottava #0 cis''' b'' fis'' cis''_1 b' \bar "||"
    \break

    % 12.9
    \clef treble \key fis \major
    \textMark \markup \italic "9.  F♯   ·   Major"
    fis'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } ais'_1 cis'' fis'' ais''_1 cis'''^2 \ottava #1 fis''' ais'''^1_1 cis''''^2_\markup \fontsize #-3 \bold "(2)" \bar "|"
    fis''''^3_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } cis'''' ais''' fis'''^3_4 \ottava #0 cis''' ais'' fis'' cis''_1 ais' \bar "|"
    \once \override NoteHead.duration-log = #0 b'1 \bar "|."
  }
}
