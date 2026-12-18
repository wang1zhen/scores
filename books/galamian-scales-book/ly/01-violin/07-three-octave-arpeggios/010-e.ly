\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 10.1
    \clef treble \key e \major
    \textMark \markup \italic "1.  E   ·   Minor"
    e'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } g'_1 b' e'' g''_1 b''^2 \ottava #1 e''' g'''^1_1 b''' \bar "|"
    e'''' b''' g''' e'''^3_4 \ottava #0 b'' g'' e'' b'_1 g' \bar "||"
    \break

    % 10.2
    \clef treble \key e \major
    \textMark \markup \italic "2.  E   ·   Flat submediant six"
    e'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_1 g'_1 c'' e'' g''_1 c''' \ottava #1 e''' g'''^1_1 c''''^3_3 \bar "|"
    e'''' c'''' g''' e'''^3_4 \ottava #0 c''' g'' e''_2 c'' g' \bar "||"
    \break

    % 10.3
    \clef treble \key e \major
    \textMark \markup \italic "3.  E   ·   Augmented"
    e'4^1_1 gis'_1 bis'_4 e''_\markup \fontsize #-3 \bold \center-column { "2" "A" } gis''_\markup \fontsize #-3 \bold \center-column { "1" "(3)" } bis''^\markup \fontsize #-3 \bold "E"_4 \ottava #1 e'''_\markup \fontsize #-3 \bold \center-column { "2" "E" } gis'''^1_1 bis'''^3_3 \bar "|"
    e'''' bis''' gis''' e'''^3_2 \ottava #0 bis''_\markup \fontsize #-3 \bold \center-column { "4" "(3)" "A" } gis''_1 e''^\markup \fontsize #-3 \bold "A"_2 bis'_4 gis'_1 \bar "||"
    \break

    % 10.4
    \clef treble \key e \major
    \textMark \markup \italic "4.  E   ·   Relative minor six"
    e'4^1_1 gis'_1 cis'' e'' gis''_1 cis''' \ottava #1 e''' gis'''^1_1 cis''''^3_3 \bar "|"
    e'''' cis'''' gis''' e'''^3_4 \ottava #0 cis''' gis'' e''_2 cis'' gis' \bar "||"
    \break

    % 10.5
    \clef treble \key e \major
    \textMark \markup \italic "5.  E   ·   Dominant seventh"
    e'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_1 gis'_1 d''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_4 e''_\markup \fontsize #-3 \bold \center-column { "2" "A" } gis''^\markup \fontsize #-3 \bold \center-column { "A" "1" }_1 d'''^4_4 \ottava #1 e'''^\markup \fontsize #-3 \bold \center-column { "E" "2" }_2 gis'''^1_\markup \fontsize #-3 \bold \center-column { "1" "E" } d''''^3_\markup \fontsize #-3 \bold \center-column { "3" "(2)" } \bar "|"
    e'''' d'''' gis'''^1_1 e'''_2 \ottava #0 d'''^2_4 gis''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_1 e''^1_2 d''^\markup \fontsize #-3 \bold \center-column { "D" "3" }_\markup \fontsize #-3 \bold \center-column { "4" "D" } gis'^\markup \fontsize #-3 \bold "G"_1 \bar "||"
    \break

    % 10.6
    \clef treble \key e \major
    \textMark \markup \italic "6.  E   ·   Subdominant six-four"
    e'4_1 a'_1 cis'' e'' a''_1 cis''' \ottava #1 e''' a'''^1_1 cis'''' \bar "|"
    e'''' cis'''' a''' e'''^3_4 \ottava #0 cis''' a'' e'' cis'' a' \bar "||"
    \break

    % 10.7
    \clef treble \key e \major
    \textMark \markup \italic "7.  E   ·   Minor subdominant six-four"
    e'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "(2)" } a'_1 c'' e'' a''_1 c''' \ottava #1 e''' a'''^1_1 c'''' \bar "|"
    e'''' c'''' a''' e'''^3_4 \ottava #0 c''' a'' e'' c'' a' \bar "||"
    \break

    % 10.8
    \clef treble \key e \major
    \textMark \markup \italic "8.  E   ·   4–3 suspension"
    e'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "(2)" } a'_1 b' e'' a''_1 b'' \ottava #1 e''' a'''^1_1 b''' \bar "|"
    e'''' b''' a''' e'''^3_4 \ottava #0 b'' a'' e'' b'_1 a' \bar "||"
    \break

    % 10.9
    \clef treble \key e \major
    \textMark \markup \italic "9.  E   ·   Major"
    e'4^1_1 gis'_1 b' e'' gis''_1 b''^2 \ottava #1 e''' gis'''^1_1 b''' \bar "|"
    e'''' b''' gis''' e'''^3_4 \ottava #0 b'' gis'' e'' b'_1 gis' \bar "||"
    \break

    % 10.10
    \clef treble \key f \major
    \textMark \markup \italic "10.  Diminished seventh of F"
    e'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } g'^2_1 bes' e'' g''_1 bes'' \ottava #1 e''' g'''^1_1 bes''' \bar "|"
    e'''' bes''' g''' e'''^\markup \fontsize #-3 \bold \center-column { "2" \circle "R" }_2 \ottava #0 bes'' g'' e''_2 bes' g' \bar "||"
  }
}
