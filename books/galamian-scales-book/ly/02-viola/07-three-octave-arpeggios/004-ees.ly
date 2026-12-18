\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 4.1
    \clef alto \key ees \major
    \textMark \markup \italic "1.  E♭   ·   Minor"
    ees4^1_2 ges bes ees' ges'_1 bes'^\markup \fontsize #-3 \bold \center-column { "D" "1" } \clef treble ees'' ges''_1 bes''^1 \bar "|"
    ees'''_4 bes''_3 ges''^2 ees''_4 \clef alto bes' ges'^2 ees' bes ges \bar "||"
    \break

    % 4.2
    \clef alto \key ees \major
    \textMark \markup \italic "2.  E♭   ·   Flat submediant six"
    ees4^1_2 ges ces' ees'^1 ges'_1 \clef treble ces'' ees''^1 ges''_1 ces'''_3 \bar "|"
    ees''' ces''' ges'' ees''_\markup \fontsize #-3 \bold \center-column { "4" "A" } ces''^2 \clef alto ges' ees' ces'^2 ges \bar "||"
    \break

    % 4.3
    \clef alto \key ees \major
    \textMark \markup \italic "3.  E♭   ·   Augmented"
    ees4^1_2 g^4_0 b^2_3 ees'^\markup \fontsize #-3 \bold \center-column { "A" "G" "1" } g'^4_1 b'^\markup \fontsize #-3 \bold \center-column { "D" "2" }_4 \clef treble ees''^1 g''^3_1 b''^2_3 \bar "|"
    ees'''_4 b'' g'' ees''_\markup \fontsize #-3 \bold \center-column { "4" "A" } \clef alto b'^\markup \fontsize #-3 \bold \center-column { "D" "2" } g'^\markup \fontsize #-3 \bold \center-column { "G" "4" }_4 ees'^1_1 b^2 g^4_0 \bar "||"
    \break

    % 4.4
    \clef alto \key ees \major
    \textMark \markup \italic "4.  E♭   ·   Relative minor six"
    ees4^1_2 g_0 c' ees'^1 g'_1 \clef treble c'' ees''^1 g''_1 c'''_3 \bar "|"
    ees''' c''' g'' ees''_\markup \fontsize #-3 \bold \center-column { "4" "A" } c''^2 \clef alto g' ees' c'^2 g \bar "||"
    \break

    % 4.5
    \clef alto \key ees \major
    \textMark \markup \italic "5.  Dominant (Seventh) of A♭"
    ees4^1_2 g_0 \parenthesize bes des'^2 ees'^1 g'_1 \parenthesize bes'_3 \clef treble des''^2_1 ees''^1_2 g''_1 \parenthesize bes''_2 des'''^2_3 \bar "|"
    ees'''^4_4 des'''^2_3 \parenthesize bes''_2 g''^3_1 ees''_4 des''^2_2 \clef alto \parenthesize bes' g'^3_3 ees' des'^2 \parenthesize bes g^3_0 \bar "||"
    \break

    % 4.6
    \clef alto \key ees \major
    \textMark \markup \italic "6.  E♭   ·   Subdominant six-four"
    ees4^1_2 aes c' ees' aes'_1 \clef treble c'' ees'' aes''^1_1 c''' \bar "|"
    ees''' c''' aes'' ees''^3_4 c'' \clef alto aes' ees' c' aes \bar "||"
    \break

    % 4.7
    \clef alto \key ees \major
    \textMark \markup \italic "7.  E♭   ·   Minor subdominant six-four"
    ees4^1_2 aes ces' ees' aes'_1 \clef treble ces'' ees'' aes''^1_1 ces''' \bar "|"
    ees''' ces''' aes'' ees''^3_4 ces'' \clef alto aes' ees' ces' aes \bar "||"
    \break

    % 4.8
    \clef alto \key ees \major
    \textMark \markup \italic "8.  E♭ with Four-three Suspension"
    ees4^1_2 aes bes ees' aes'_1 bes' \clef treble ees'' aes''^1_1 bes'' \bar "|"
    ees''' bes'' aes'' ees''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_\markup \fontsize #-3 \bold \center-column { "4" "A" } \clef alto bes' aes' ees' bes aes \bar "||"
    \break

    % 4.9
    \clef alto \key ees \major
    \textMark \markup \italic "9.  E♭   ·   Major"
    ees4^1_2 g bes ees' g'_1 bes'^1 \clef treble ees'' g''_1 bes''^1 \bar "|"
    ees'''_4 bes'' g''^2 ees''_\markup \fontsize #-3 \bold \center-column { "4" "A" } \clef alto bes' g'^2 ees' bes g \bar "||"
    \break

    % 4.10
    \clef alto \key e \major
    \textMark \markup \italic "10.  Diminished (Seventh) of E"
    dis4_1 fis^2_3 a_1 \parenthesize c'_3 dis'^4_1 fis'_2 a'^1_0 \parenthesize c''_2 \clef treble dis''_4 fis''^2_1 a''^1_2 \parenthesize c'''_3 \bar "|"
    dis'''_4 \parenthesize c'''_3 a''_3 fis''_2 dis''^2_4 \clef alto \parenthesize c''_1 a'^0_0 fis'_3 dis'_1 \parenthesize c'_1 a_3 fis_3 \bar "||"
  }
}
