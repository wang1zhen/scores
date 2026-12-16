\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 11.1
    \clef alto \key bes \major
    \textMark \markup \italic "1.  B♭   ·   Minor"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(C)" } des'_1 f' bes' \clef treble des''_1 f''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } bes'' des'''^1_1 f'''^2_3 \bar "|"
    bes'''^3_4 f''' des''' bes''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } f'' des'' \clef alto bes'_1 f' des' \bar "||"
    \break

    % 11.2
    \clef alto \key bes \major
    \textMark \markup \italic "2.  B♭   ·   Flat submediant six"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(C)" } des'_1 ges' bes' \clef treble des''_1 ges'' bes'' des'''^1_1 ges'''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_3 \bar "|"
    bes'''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" }_4 ges''' des''' bes''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } ges'' des'' \clef alto bes'_2 ges' des' \bar "||"
    \break

    % 11.3
    \clef alto \key bes \major
    \textMark \markup \italic "3.  B♭   ·   Augmented"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } d'_1 fis'_4 bes'_\markup \fontsize #-3 \bold \center-column { "2" "D" } \clef treble d''_1 fis''^1_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } bes''_\markup \fontsize #-3 \bold \center-column { "2" "A" } d'''^1_1 fis'''^2_2 \bar "|"
    bes'''^3_3 fis''' d''' bes''^3_2 fis''_\markup \fontsize #-3 \bold \center-column { "4" "(3)" "D" } d''_1 \clef alto bes'_2 fis'_\markup \fontsize #-3 \bold \center-column { "4" "G" } d'_1 \bar "||"
    \break

    % 11.4
    \clef alto \key bes \major
    \textMark \markup \italic "4.  B♭   ·   Relative minor six"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(C)" } d'_1 g' bes' \clef treble d''_1 g'' bes'' d'''^1_1 g'''^2_3 \bar "|"
    bes'''^3_4 g''' d''' bes''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } g'' d'' \clef alto bes'_2 g' d' \bar "||"
    \break

    % 11.5
    \clef alto \key bes \major
    \textMark \markup \italic "5.  B♭   ·   Dominant seventh"
    bes4^1_\markup \fontsize #-3 \bold \center-column { "2" "C" } d'_4 \parenthesize f'_2 aes'^\markup \fontsize #-3 \bold \center-column { "G" "2" }_4 bes' \clef treble d''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_1 \parenthesize f''_1 aes''^4_1 bes''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_2 d'''^1_1 \parenthesize f'''_2 aes'''^2_3 \bar "|"
    bes'''^3_4 aes'''_3 \parenthesize f'''_2 d'''^1_1 bes''^2_4 aes''^\markup \fontsize #-3 \bold \center-column { "D" "4" } \parenthesize f''_1 d''^1_\markup \fontsize #-3 \bold \center-column { "3" "D" } \clef alto bes'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_1 aes'_\markup \fontsize #-3 \bold \center-column { "4" "G" } \parenthesize f'_2 d'^\markup \fontsize #-3 \bold \center-column { "C" "3" }_4 \bar "||"
    \break

    % 11.6
    \clef alto \key bes \major
    \textMark \markup \italic "6.  B♭   ·   Subdominant six-four"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(C)" } ees'_1 g' bes'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } \clef treble ees''_1 g''_\markup \fontsize #-3 \bold \underline "1" bes'' ees'''^1_\markup \fontsize #-3 \bold \center-column { "1" \underline "1" } g'''^2_\markup \fontsize #-3 \bold \center-column { "2" \underline "3" } \bar "|"
    bes'''^3_\markup \fontsize #-3 \bold \center-column { "3" \underline "4" } g''' ees''' bes''^3_\markup \fontsize #-3 \bold \center-column { \underline "4" \circle "R" } g'' ees'' \clef alto bes' g' ees' \bar "||"
    \break

    % 11.7
    \clef alto \key bes \major
    \textMark \markup \italic "7.  B♭   ·   Minor subdominant six-four"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(C)" } ees'_1 ges' bes'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } \clef treble ees''_1 ges''_\markup \fontsize #-3 \bold \underline "1" bes'' ees'''^1_\markup \fontsize #-3 \bold \center-column { "1" \underline "1" } ges'''^2_\markup \fontsize #-3 \bold \center-column { "2" \underline "3" } \bar "|"
    bes'''^3_\markup \fontsize #-3 \bold \center-column { "3" \underline "4" } ges''' ees''' bes''^3_\markup \fontsize #-3 \bold \center-column { \underline "4" \circle "R" } ges'' ees'' \clef alto bes' ges'_2 ees' \bar "||"
    \break

    % 11.8
    \clef alto \key bes \major
    \textMark \markup \italic "8.  B♭   ·   4–3 suspension"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } ees'_1 f' bes' \clef treble ees''_1 f'' bes'' ees'''^1_1 f''' \bar "|"
    bes'''^3_3 f'''^2_2 ees''' bes''^3_4 f'' ees'' \clef alto bes' f'_1 ees' \bar "||"
    \break

    % 11.9
    \clef alto \key bes \major
    \textMark \markup \italic "9.  B♭   ·   Major"
    bes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(C)" } d'_1 f' bes' \clef treble d''_1 f''^2 bes'' d'''^1_1 f'''^2_\markup \fontsize #-3 \bold \center-column { "2" "(3)" \underline "(3)" } \bar "|"
    bes'''^3_\markup \fontsize #-3 \bold \center-column { "3" "(4)" \underline "(4)" } f''' d''' bes''^3_4 f'' d'' \clef alto bes' f'_1 d' \bar "||"
    \break

    % 11.10
    \clef alto \key b \major
    \textMark \markup \italic "10.  Diminished seventh of B"
    ais4^\markup \fontsize #-3 \bold "C"_\markup \fontsize #-3 \bold \center-column { "2" "C" } cis'^2_4 e'_1 \parenthesize g'_3 ais'_1 \clef treble cis''_1 e''_1 \parenthesize g''_3 ais''_4 cis'''^1_2 e'''^2_1 \parenthesize g'''_3 \bar "|"
    ais'''^3_4 \parenthesize g''' e'''_2 cis'''_1 ais''^2_4 \parenthesize g''_2 e''_4 cis''_3 \clef alto ais'_1 \parenthesize g'_3 e'_1 cis'_4 \bar "||"
  }
}
