\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 1.1
    \clef treble \key c \major
    \textMark \markup \italic "1.  G   ·   Minor"
    g4 bes^2_1 d'^0_3 g'^1 bes' d'' g''^1 bes'' d'''_1 \bar "|"
    g''' d''' bes''_\markup \fontsize #-3 \bold \center-column { "3" "E" } g'' d''^\markup \fontsize #-3 \bold \center-column { "(3)" "1" } bes' g' d'^0 bes \bar "||"
    \break

    % 1.2
    \clef treble \key c \major
    \textMark \markup \italic "2.  G   ·   Flat submediant six"
    g4 bes^2_\markup \fontsize #-3 \bold \center-column { "1" \circle "R" } ees' g'^1 bes' ees'' g''^1 bes'' ees'''_2 \bar "|"
    g''' ees''' bes''_\markup \fontsize #-3 \bold \center-column { "3" "E" } g'' ees''^4 bes' g' ees' bes \bar "||"
    \break

    % 1.3
    \clef treble \key c \major
    \textMark \markup \italic "3.  G   ·   Augmented"
    g4 b^3_1 dis'_4 g'^1 b'^4_\markup \fontsize #-3 \bold \center-column { "1" "D" } dis''^2_4 g''^1_2 b''^3_\markup \fontsize #-3 \bold \center-column { "1" "E" } dis'''_3 \bar "|"
    g'''_4 dis''' b''^3_1 g''_2 dis''^2 b'^4_1 g'^1_2 dis' b^1 \bar "||"
    \break

    % 1.4
    \clef treble \key c \major
    \textMark \markup \italic "4.  G   ·   Relative minor six"
    g4 b^2_1 e' g'^1 b' e'' g''^1 b''_1 e'''_3 \bar "|"
    g'''_4 e''' b''_1 g''_1 e''^4 b' g' e' b \bar "||"
    \break

    % 1.5
    \clef treble \key c \major
    \textMark \markup \italic "5.  G   ·   Dominant seventh"
    g4 b^3_1 f'^2_4 g'^1_2 b'_\markup \fontsize #-3 \bold \center-column { "1" "D" } f''^2_4 g''^1_\markup \fontsize #-3 \bold \center-column { "2" "A" } b''_\markup \fontsize #-3 \bold \center-column { "1" "E" } f'''^2_3 \bar "|"
    g'''^4 f''' b''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_1 g''_2 f''^2_\markup \fontsize #-3 \bold \center-column { "4" "D" } b'^3_1 g'_2 f'^2_4 b^3_1 \bar "||"
    \break

    % 1.6
    \clef treble \key c \major
    \textMark \markup \italic "6.  G   ·   Subdominant six-four"
    g4 c'^2_1 e' g' c'' e'' g''_2 c'''^1 e''' \bar "|"
    g''' e''' c''' g''^1 e''_2 c'' g' e' c' \bar "||"
    \break

    % 1.7
    \clef treble \key c \major
    \textMark \markup \italic "7.  G   ·   Minor subdominant six-four"
    g4 c'^2_1 ees' g' c'' ees'' g''_1 c'''^1 ees''' \bar "|"
    g''' ees''' c''' g''^1 ees''_2 c'' g' ees' c' \bar "||"
    \break

    % 1.8
    \clef treble \key c \major
    \textMark \markup \italic "8.  G   ·   4–3 suspension"
    g4 c'^2_1 d' g' c'' d'' g''_1 c'''^1 d''' \bar "|"
    g''' d''' c''' g''^1 d''_1 c'' g' d' c' \bar "||"
    \break

    % 1.9
    \clef treble \key c \major
    \textMark \markup \italic "9.  G   ·   Major"
    g4 b^2_1 d'^0 g'^1 b'_1 d'' g''^1 b'' d''' \bar "|"
    g''' d''' b'' g'' d''^\markup \fontsize #-3 \bold \center-column { "(1)" "3" } b' g'_2 d'^0 b \bar "||"
    \break

    % 1.10
    \clef treble \key aes \major
    \textMark \markup \italic "10.  Diminished seventh of A♭"
    g4 bes_1 des'^4 g' bes' des''^1 g''_1 bes'' des'''^1 \bar "|"
    g''' des''' bes''^4 g'' des''_2 bes' g' des' bes \bar "||"
  }
}
