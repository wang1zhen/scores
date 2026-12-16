\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 3.1
    \clef treble \key a \major
    \textMark \markup \italic "1.  A   ·   Minor"
    a4 c' e' a'^0_0 c'' e''^1_0 a''_1 \ottava #1 c''' e'''^1_1 \bar "|"
    a''' e''' c'''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_3 \ottava #0 a'' e''^\markup \fontsize #-3 \bold \center-column { "(1)" "0" }_0 c''^\markup \fontsize #-3 \bold "(2)" a' e' c' \bar "||"
    \break

    % 3.2
    \clef treble \key a \major
    \textMark \markup \italic "2.  A   ·   Flat submediant six"
    a4 c' f' a'^1_0 c'' f''_\markup \fontsize #-3 \bold \center-column { "1" "E" } a''^1 \ottava #1 c'''_1 f'''_3 \bar "|"
    a''' f''' c''' \ottava #0 a''_\markup \fontsize #-3 \bold \center-column { "3" "E" } f''^2 c'' a' f'^2 c' \bar "||"
    \break

    % 3.3
    \clef treble \key a \major
    \textMark \markup \italic "3.  A   ·   Augmented"
    a4 cis'^4_4 eis'^2_2 a'^1_0 cis''^4_3 eis''^2_\markup \fontsize #-3 \bold \center-column { "1" "E" } a''^\markup \fontsize #-3 \bold \center-column { "A" "1" } \ottava #1 cis'''^3_1 eis'''^2_3 \bar "|"
    a''' eis''' cis''' \ottava #0 a''_\markup \fontsize #-3 \bold \center-column { "3" "E" } eis''^2 cis''^4_3 a'_0 eis'^2 cis'^4_4 \bar "||"
    \break

    % 3.4
    \clef treble \key a \major
    \textMark \markup \italic "4.  A   ·   Relative minor six"
    a4 cis'^3_1 fis' a'^1_0 cis'' fis'' a''^1 \ottava #1 cis'''_1 fis'''_3 \bar "|"
    a'''_4 fis''' cis''' \ottava #0 a''_3 fis''^2 cis'' a' fis'^2 cis' \bar "||"
    \break

    % 3.5
    \clef treble \key a \major
    \textMark \markup \italic "5.  A   ·   Dominant seventh"
    a4 cis'_4 g'^2_3 a'^1_0 cis'' g''^2_\markup \fontsize #-3 \bold \center-column { "1" "E" } a''^1 \ottava #1 cis'''_1 g'''^2_3 \bar "|"
    a'''^4 g''' cis''' \ottava #0 a''_\markup \fontsize #-3 \bold \center-column { "2" "E" } g''^2 cis''^3_2 a'_0 g'^2_3 cis'^3_4 \bar "||"
    \break

    % 3.6
    \clef treble \key a \major
    \textMark \markup \italic "6.  A   ·   Subdominant six-four"
    a4 d'_4 fis' a'^0_0 d''^1_1 fis'' a''^\markup \fontsize #-3 \bold \center-column { "(1)" "2" } \ottava #1 d'''_1 fis''' \bar "|"
    a''' fis''' d''' \ottava #0 a''^3_3 fis'' d'' a'^0_0 fis' d' \bar "||"
    \break

    % 3.7
    \clef treble \key a \major
    \textMark \markup \italic "7.  A   ·   Minor subdominant six-four"
    a4 d'_4 f' a'^0_0 d''^1_1 f'' a''^\markup \fontsize #-3 \bold \center-column { "(1)" "2" } \ottava #1 d'''_1 f''' \bar "|"
    a''' f''' d''' \ottava #0 a''^3_\markup \fontsize #-3 \bold \center-column { "3" "E" } f'' d'' a'^0 f' d' \bar "||"
    \break

    % 3.8
    \clef treble \key a \major
    \textMark \markup \italic "8.  A   ·   4–3 suspension"
    a4 d'_4 e' a'^0_0 d''^1 e''_0 a''^2 \ottava #1 d'''_1 e''' \bar "|"
    a''' e''' d''' \ottava #0 a''_\markup \fontsize #-3 \bold \center-column { "3" "E" } e''^\markup \fontsize #-3 \bold \center-column { "(0)" "4" }_0 d'' a'_4 e' d' \bar "||"
    \break

    % 3.9
    \clef treble \key a \major
    \textMark \markup \italic "9.  A   ·   Major"
    a4 cis' e' a'^0_0 cis'' e''^1_0 a''_1 \ottava #1 cis''' e'''^1_1 \bar "|"
    a'''_4 e''' cis'''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_3 \ottava #0 a'' e''^\markup \fontsize #-3 \bold \center-column { "(1)" "0" }_0 cis''^\markup \fontsize #-3 \bold "(2)" a' e' cis' \bar "||"
    \break

    % 3.10
    \clef treble \key bes \major
    \textMark \markup \italic "10.  Diminished seventh of B♭"
    a4^1 c'_1 ees' a'^0 c'' ees''^1 a'' \ottava #1 c''' ees'''^1_1 \bar "|"
    a''' ees''' c'''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_3 \ottava #0 a'' ees'' c''^2 a'^\markup \fontsize #-3 \bold "(0)" ees' c' \bar "||"
  }
}
