\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 6.1
    \clef treble \key c \major
    \textMark \markup \italic "1.  C   ·   Minor"
    c'4^1_2 ees' g' c'' ees''_1 g''^2 \ottava #1 c''' ees'''^1_1 g''' \bar "|"
    c''''_4 g''' ees''' c'''^3_4 \ottava #0 g'' ees'' c'' g' ees' \bar "||"
    \break

    % 6.2
    \clef treble \key c \major
    \textMark \markup \italic "2.  C   ·   Flat submediant six"
    c'4^1_2 ees' aes' c''^1 ees''_1 aes'' \ottava #1 c'''^1 ees'''_1 aes'''_3 \bar "|"
    c''''_4 aes''' ees''' c'''_4 \ottava #0 aes''^2 ees'' c'' aes'^2 ees' \bar "||"
    \break

    % 6.3
    \clef treble \key c \major
    \textMark \markup \italic "3.  C   ·   Augmented"
    c'4^1_2 e'^4_1 gis'^\markup \fontsize #-3 \bold \center-column { "D" "2" }_3 c''^1_\markup \fontsize #-3 \bold \center-column { "1" "A" } e''^4_1 gis''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_4 \ottava #1 c'''^1 e'''^3_1 gis'''^2_3 \bar "|"
    c''''_4 gis''' e''' c'''_4 \ottava #0 gis''^2 e''^4_1 c''^1_1 gis'^2_3 e'^4_1 \bar "||"
    \break

    % 6.4
    \clef treble \key c \major
    \textMark \markup \italic "4.  C   ·   Relative minor six"
    c'4^1_2 e'_1 a'_3 c''^1 e''_1 a'' \ottava #1 c'''^1 e'''_1 a'''_3 \bar "|"
    c''''_4 a''' e''' c'''_4 \ottava #0 a''^2 e'' c'' a' e' \bar "||"
    \break

    % 6.5
    \clef treble \key c \major
    \textMark \markup \italic "5.  C   ·   Dominant seventh"
    c'4^1_2 e'_\markup \fontsize #-3 \bold \center-column { "1" "D" } bes'^2_1 c''^1_1 e''_1 bes''^2_4 \ottava #1 c'''^1_\markup \fontsize #-3 \bold \center-column { "2" "E" } e'''_1 bes'''^2_3 \bar "|"
    c''''^4 bes''' e'''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_1 c'''_2 \ottava #0 bes''^2_\markup \fontsize #-3 \bold \center-column { "4" "A" } e''^3_1 c''_2 bes'^2_4 e'^3_1 \bar "||"
    \break

    % 6.6
    \clef treble \key c \major
    \textMark \markup \italic "6.  C   ·   Subdominant six-four"
    c'4^1_2 f' a' c'' f''_1 a'' \ottava #1 c''' f'''^1_1 a''' \bar "|"
    c'''' a''' f''' c'''^3_4 \ottava #0 a'' f'' c'' a' f' \bar "||"
    \break

    % 6.7
    \clef treble \key c \major
    \textMark \markup \italic "7.  C   ·   Minor subdominant six-four"
    c'4^1_2 f' aes' c'' f''_1 aes'' \ottava #1 c''' f'''^1_1 aes''' \bar "|"
    c'''' aes''' f''' c'''^\markup \fontsize #-3 \bold \center-column { "E" "3" }_4 \ottava #0 aes'' f'' c'' aes' f' \bar "||"
    \break

    % 6.8
    \clef treble \key c \major
    \textMark \markup \italic "8.  C   ·   4–3 suspension"
    c'4^1_2 f' g' c'' f''_1 g'' \ottava #1 c''' f'''^1_1 g''' \bar "|"
    c'''' g''' f''' c'''^3_4 \ottava #0 g'' f'' c'' g' f' \bar "||"
    \break

    % 6.9
    \clef treble \key c \major
    \textMark \markup \italic "9.  C   ·   Major"
    c'4^1_2 e' g' c'' e''_\markup \fontsize #-3 \bold \center-column { "1" "(3)" } g''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } \ottava #1 c''' e'''^1_\markup \fontsize #-3 \bold \center-column { "1" "(1)" } g''' \bar "|"
    c'''' g''' e''' c'''^3_4 \ottava #0 g'' e'' c'' g' e' \bar "||"
    \break

    % 6.10
    \clef treble \key des \major
    \textMark \markup \italic "10.  Diminished seventh of D♭"
    c'4^1_2 ees'^2 ges' c'' ees''_1 ges'' \ottava #1 c''' ees'''^1_1 ges''' \bar "|"
    c'''' ges''' ees''' c'''^2_4 \ottava #0 ges'' ees'' c'' ges' ees' \bar "||"
  }
}
