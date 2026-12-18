\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 4.1
    \clef treble \key bes \major
    \textMark \markup \italic "1.  B♭   ·   Minor"
    bes4^1_2 des' f' bes' des''_1 f''^1 bes'' \ottava #1 des'''_1 f'''^1 \bar "|"
    bes'''_4 f'''_3 des'''^2 \ottava #0 bes''_4 f'' des''^2 bes' f' des' \bar "||"
    \break

    % 4.2
    \clef treble \key bes \major
    \textMark \markup \italic "2.  B♭   ·   Flat submediant six"
    bes4^1_2 des' ges' bes'^1 des''_1 ges'' bes''^1 \ottava #1 des'''_1 ges'''_3 \bar "|"
    bes''' ges''' des''' \ottava #0 bes''_\markup \fontsize #-3 \bold \center-column { "4" "E" } ges''^2 des'' bes' ges'^2 des' \bar "||"
    \break

    % 4.3
    \clef treble \key bes \major
    \textMark \markup \italic "3.  B♭   ·   Augmented"
    bes4^1_2 d'^4_0 fis'^2_3 bes'^\markup \fontsize #-3 \bold \center-column { "D" "1" } d''^4_1 fis''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_4 bes''^1 \ottava #1 d'''^3_1 fis'''^2_3 \bar "|"
    bes'''_4 fis''' d''' \ottava #0 bes''_\markup \fontsize #-3 \bold \center-column { "4" "E" } fis''^\markup \fontsize #-3 \bold \center-column { "A" "2" } d''^\markup \fontsize #-3 \bold \center-column { "D" "4" }_4 bes'^1_1 fis'^2 d'^4_0 \bar "||"
    \break

    % 4.4
    \clef treble \key bes \major
    \textMark \markup \italic "4.  B♭   ·   Relative minor six"
    bes4^1_2 d'_0 g' bes'^1 d''_1 g'' bes''^1 \ottava #1 d'''_1 g'''_3 \bar "|"
    bes''' g''' d''' \ottava #0 bes''_\markup \fontsize #-3 \bold \center-column { "4" "E" } g''^2 d'' bes' g'^2 d' \bar "||"
    \break

    % 4.5
    \clef treble \key bes \major
    \textMark \markup \italic "5.  B♭   ·   Dominant seventh"
    bes4^1_2 d'_0 aes'^2 bes'^1 d''_1 aes''^2_4 bes''^1_2 \ottava #1 d'''_1 aes'''^2_3 \bar "|"
    bes'''^4 aes'''^2 d'''^3 \ottava #0 bes''_\markup \fontsize #-3 \bold \center-column { "4" "E" } aes''^2_2 d''^3_3 bes' aes'^2 d'^3_0 \bar "||"
    \break

    % 4.6
    \clef treble \key bes \major
    \textMark \markup \italic "6.  B♭   ·   Subdominant six-four"
    bes4^1_2 ees' g' bes' ees''_1 g'' bes'' \ottava #1 ees'''^1_1 g''' \bar "|"
    bes''' g''' ees''' \ottava #0 bes''^3_4 g'' ees'' bes' g' ees' \bar "||"
    \break

    % 4.7
    \clef treble \key bes \major
    \textMark \markup \italic "7.  B♭   ·   Minor subdominant six-four"
    bes4^1_2 ees' ges' bes' ees''_1 ges'' bes'' \ottava #1 ees'''^1_1 ges''' \bar "|"
    bes''' ges''' ees''' \ottava #0 bes''^3_4 ges'' ees'' bes' ges' ees' \bar "||"
    \break

    % 4.8
    \clef treble \key bes \major
    \textMark \markup \italic "8.  B♭   ·   4–3 suspension"
    bes4^1_2 ees' f' bes' ees''_1 f'' bes'' \ottava #1 ees'''^1_1 f''' \bar "|"
    bes''' f''' ees''' \ottava #0 bes''^\markup \fontsize #-3 \bold \center-column { "E" "3" }_\markup \fontsize #-3 \bold \center-column { "4" "E" } f'' ees'' bes' f' ees' \bar "||"
    \break

    % 4.9
    \clef treble \key bes \major
    \textMark \markup \italic "9.  B♭   ·   Major"
    bes4^1_2 d' f' bes' d''_1 f''^1 bes'' \ottava #1 d'''_1 f'''^1 \bar "|"
    bes'''_4 f''' d'''^2 \ottava #0 bes''_\markup \fontsize #-3 \bold \center-column { "4" "E" } f'' d''^2 bes' f' d' \bar "||"
    \break

    % 4.10
    \clef treble \key b \major
    \textMark \markup \italic "10.  Diminished seventh of B"
    ais4^1_1 cis'^3_3 e' ais' cis'' e''^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_1 ais''^1_1 \ottava #1 cis''' e'''^\markup \fontsize #-3 \bold \center-column { "2" "1" }_1 \bar "|"
    ais'''^4 e''' cis'''^4 \ottava #0 ais''_4 e''_0 cis'' ais' e'_4 cis' \bar "||"
  }
}
