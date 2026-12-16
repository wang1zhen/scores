\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 3.1
    \clef alto \key d \major
    \textMark \markup \italic "1.  D   ·   Minor"
    d4 f a d'^0_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" } f' a'^1_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" } \clef treble d''_1 f'' a''^1_1 \bar "|"
    d''' a'' f''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_\markup \fontsize #-3 \bold \center-column { "3" \underline "(3)" "(D)" } d'' \clef alto a'^\markup \fontsize #-3 \bold \center-column { "(1)" "0" }_\markup \fontsize #-3 \bold \center-column { "0" \underline "1" } f'^\markup \fontsize #-3 \bold "(2)"_\markup \fontsize #-3 \bold \underline "3" d' a_\markup \fontsize #-3 \bold \underline "(1)" f \bar "||"
    \break

    % 3.2
    \clef alto \key d \major
    \textMark \markup \italic "2.  D   ·   Flat submediant six"
    d4 f bes d'^1_0 f' bes'_\markup \fontsize #-3 \bold \center-column { "1" "A" } \clef treble d''^1 f''_1 bes''_3 \bar "|"
    d''' bes'' f'' d''_\markup \fontsize #-3 \bold \center-column { "3" "A" } \clef alto bes'^2 f' d' bes^2 f \bar "||"
    \break

    % 3.3
    \clef alto \key d \major
    \textMark \markup \italic "3.  D   ·   Augmented"
    d4 fis^4_4 ais^2_2 d'^1_0 fis'^4_3 ais'^2_\markup \fontsize #-3 \bold \center-column { "1" "A" } \clef treble d''^\markup \fontsize #-3 \bold \center-column { "D" "1" } fis''^3_1 ais''^2_3 \bar "|"
    d''' ais'' fis'' d''_\markup \fontsize #-3 \bold \center-column { "3" "A" } \clef alto ais'^2 fis'^4_3 d'_0 ais^2 fis^4_4 \bar "||"
    \break

    % 3.4
    \clef alto \key d \major
    \textMark \markup \italic "4.  D   ·   Relative minor six"
    d4 fis^3_1 b d'^1_0 fis' b' \clef treble d''^1 fis''_1 b''_3 \bar "|"
    d'''_4 b'' fis'' d''_3 \clef alto b'^2 fis' d' b^2 fis \bar "||"
    \break

    % 3.5
    \clef alto \key d \major
    \textMark \markup \italic "5.  D   ·   Dominant seventh"
    d4 fis \parenthesize a c'^2 d'^1_0 fis' \parenthesize a'_1 \clef treble c''_3 d''_4 fis''_2 \parenthesize a''_1 c'''^2_3 \bar "|"
    d'''^4 c''' \parenthesize a'' fis''_1 d'' c''^2 \clef alto \parenthesize a' fis'^3 d'_0 c'^2_3 \parenthesize a fis^3 \bar "||"
    \break

    % 3.6
    \clef alto \key d \major
    \textMark \markup \italic "6.  D   ·   Subdominant six-four"
    d4 g_4 b d'^0_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" } g'^1_\markup \fontsize #-3 \bold \center-column { "1" \underline "4" } b'_2 \clef treble d''^\markup \fontsize #-3 \bold \center-column { "(1)" "2" }_\markup \fontsize #-3 \bold \center-column { \underline "(1)" "(D)" } g''_\markup \fontsize #-3 \bold \underline "(4)" b'' \bar "|"
    d''' b'' g''_\markup \fontsize #-3 \bold \center-column { \underline "(4)" "(D)" } d''^3_\markup \fontsize #-3 \bold \underline "1" \clef alto b'_\markup \fontsize #-3 \bold \underline "2" g'_\markup \fontsize #-3 \bold \center-column { \underline "4" "(G)" } d'^0_\markup \fontsize #-3 \bold \center-column { "0" \underline "1" } b_\markup \fontsize #-3 \bold \underline "(2)" g \bar "||"
    \break

    % 3.7
    \clef alto \key d \major
    \textMark \markup \italic "7.  D   ·   Minor subdominant six-four"
    d4 g_4 bes d'^0_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" } g'^1_\markup \fontsize #-3 \bold \center-column { "1" \underline "4" } bes' \clef treble d''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_\markup \fontsize #-3 \bold \center-column { \underline "(1)" "(D)" } g''_1 bes'' \bar "|"
    d''' bes'' g''_\markup \fontsize #-3 \bold \center-column { \underline "(4)" "(D)" } d''^3_\markup \fontsize #-3 \bold \underline "1" \clef alto bes'^3_\markup \fontsize #-3 \bold \underline "2" g'_\markup \fontsize #-3 \bold \center-column { \underline "4" "(G)" } d'^0_\markup \fontsize #-3 \bold \underline "1" bes_\markup \fontsize #-3 \bold \underline "(2)" g \bar "||"
    \break

    % 3.8
    \clef alto \key d \major
    \textMark \markup \italic "8.  D   ·   4–3 suspension"
    d4 g_4 a d'^0_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" } g'^1 a'_0 \clef treble d''^2_\markup \fontsize #-3 \bold \underline "(1)" g''_1 a'' \bar "|"
    d''' a'' g'' d''_\markup \fontsize #-3 \bold \center-column { "3" "A" \underline "(1)" "(A)" } \clef alto a'^\markup \fontsize #-3 \bold \center-column { "(0)" "4" }_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" "(D)" } g' d'_4 a_\markup \fontsize #-3 \bold \underline "1" g \bar "||"
    \break

    % 3.9
    \clef alto \key d \major
    \textMark \markup \italic "9.  D   ·   Major"
    d4 fis a d'^0_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" } fis' a'^1_\markup \fontsize #-3 \bold \center-column { "0" \underline "(1)" "(D)" } \clef treble d''_1 fis'' a''^1_1 \bar "|"
    d'''_4 a'' fis''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_\markup \fontsize #-3 \bold \center-column { "3" \underline "(3)" "(A)" "(D)" } d''_\markup \fontsize #-3 \bold \underline "1" \clef alto a'^\markup \fontsize #-3 \bold \center-column { "(1)" "0" }_\markup \fontsize #-3 \bold \center-column { "0" \underline "1" } fis'^\markup \fontsize #-3 \bold "(2)" d' a_\markup \fontsize #-3 \bold \underline "(1)" fis \bar "||"
    \break

    % 3.10
    \clef alto \key ees \major
    \textMark \markup \italic "10.  Diminished seventh of E♭"
    d4 f^1 aes_1 \parenthesize b_3 d'^0_0 f'_2 aes'^1_4 \parenthesize b'_\markup \fontsize #-3 \bold \center-column { "1" "A" } \clef treble d''_3 f''_1 aes''^1_2 \parenthesize b''_3 \bar "|"
    d'''_4 \parenthesize b''_3 aes''_2 f''_1 d''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_3 \clef alto \parenthesize b'_1 aes'_4 f'^2 d'^\markup \fontsize #-3 \bold "(0)" \parenthesize b aes f \bar "||"
  }
}
