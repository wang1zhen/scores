\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 8.1
    \clef treble \key d \major
    \textMark \markup \italic "1.  D   ·   Minor"
    d'4^1_0 f'_1 a' d'' f''_1 a''^\markup \fontsize #-3 \bold "(2)" \ottava #1 d''' f'''^1_1 a''' \bar "|"
    d'''' a''' f''' d'''^3_4 \ottava #0 a'' f'' d'' a'_0 f'_1 \bar "||"
    \break

    % 8.2
    \clef treble \key d \major
    \textMark \markup \italic "2.  D   ·   Flat submediant six"
    d'4^1_0 f'_1 bes'_4 d'' f''_1 bes'' \ottava #1 d''' f'''^1_1 bes'''^3_3 \bar "|"
    d'''' bes''' f''' d'''^3_2 \ottava #0 bes'' f'' d''_2 bes' f' \bar "||"
    \break

    % 8.3
    \clef treble \key d \major
    \textMark \markup \italic "3.  D   ·   Augmented"
    d'4^1_0 fis'^4_1 ais'^2_4 d''_\markup \fontsize #-3 \bold "A" fis''^\markup \fontsize #-3 \bold \center-column { "A" "1" }_1 ais''^\markup \fontsize #-3 \bold "E"_4 \ottava #1 d''' fis'''^1_1 ais'''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_3 \bar "|"
    d''''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" }_4 ais''' fis''' d'''^3_2 \ottava #0 ais''_\markup \fontsize #-3 \bold \center-column { "4" "A" } fis''_1 d''_2 ais'_4 fis'_1 \bar "||"
    \break

    % 8.4
    \clef treble \key d \major
    \textMark \markup \italic "4.  D   ·   Relative minor six"
    d'4^1_0 fis'_1 b'_4 d'' fis''_1 b'' \ottava #1 d''' fis'''^1_1 b'''^3_3 \bar "|"
    d'''' b''' fis''' d'''^3_2 \ottava #0 b'' fis'' d''_2 b' fis' \bar "||"
    \break

    % 8.5
    \clef treble \key d \major
    \textMark \markup \italic "5.  D   ·   Dominant seventh"
    d'4^1_0 fis'_1 c''^2_4 d''^4_2 fis''^2_1 c'''^\markup \fontsize #-3 \bold \center-column { "E" "1" }_4 \ottava #1 d''' fis'''^1_1 c''''^3_3 \bar "|"
    d'''' c'''' fis'''^1_1 d'''_2 \ottava #0 c'''^2_4 fis''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_\markup \fontsize #-3 \bold \center-column { "1" "A" } d''^\markup \fontsize #-3 \bold \center-column { "D" "4" }_2 c''^2_4 fis'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_1 \bar "||"
    \break

    % 8.6
    \clef treble \key d \major
    \textMark \markup \italic "6.  D   ·   Subdominant six-four"
    d'4^1_0 g'_1 b' d''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } g''_1 b'' \ottava #1 d''' g'''^1_1 b''' \bar "|"
    d''''_4 b''' g''' d'''^3_4 \ottava #0 b'' g'' d'' b' g' \bar "||"
    \break

    % 8.7
    \clef treble \key d \major
    \textMark \markup \italic "7.  D   ·   Minor subdominant six-four"
    d'4^1_0 g'_1 bes' d''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } g''_1 bes'' \ottava #1 d''' g'''^1_1 bes''' \bar "|"
    d'''' bes''' g''' d'''^3_4 \ottava #0 bes'' g'' d'' bes' g' \bar "||"
    \break

    % 8.8
    \clef treble \key d \major
    \textMark \markup \italic "8.  D   ·   4–3 suspension"
    d'4^1_0 g'_1 a' d'' g''_1 a'' \ottava #1 d''' g'''^1_1 a''' \bar "|"
    d''''_4 a''' g''' d'''^3_4 \ottava #0 a'' g'' d'' a' g' \bar "||"
    \break

    % 8.9
    \clef treble \key d \major
    \textMark \markup \italic "9.  D   ·   Major"
    d'4^1_0 fis'_1 a' d'' fis''_1 a''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } \ottava #1 d''' fis'''^1_1 a''' \bar "|"
    d'''' a''' fis''' d'''^3_4 \ottava #0 a'' fis'' d'' a'_0 fis'_1 \bar "||"
    \break

    % 8.10
    \clef treble \key ees \major
    \textMark \markup \italic "10.  Diminished seventh of E♭"
    d'4^1_0 f'^2_1 aes' d'' f'' aes'' \ottava #1 d''' f'''^1_1 aes'''^3 \bar "|"
    d'''' aes''' f''' d'''^2_2 \ottava #0 aes'' f'' d''_2 aes' f' \bar "||"
  }
}
