\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 10.1
    \clef alto \key a \major
    \textMark \markup \italic "1.  A   ·   Minor"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } c'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(3)" } e' a'_\markup \fontsize #-3 \bold \underline "1" \clef treble c''_1 e''^2 a''_\markup \fontsize #-3 \bold \underline "1" c'''^1_\markup \fontsize #-3 \bold \center-column { "1" \underline "2" } e'''_\markup \fontsize #-3 \bold \underline "(3)" \bar "|"
    a'''_\markup \fontsize #-3 \bold \underline "(4)" e''' c''' a''^3_\markup \fontsize #-3 \bold \center-column { "4" \underline "1" } e''_\markup \fontsize #-3 \bold \underline "(4)" c'' \clef alto a' e'_1 c' \bar "||"
    \break

    % 10.2
    \clef alto \key a \major
    \textMark \markup \italic "2.  A   ·   Flat submediant six"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } c'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(3)" } f' a'_\markup \fontsize #-3 \bold \underline "1" \clef treble c''_1 f'' a''_\markup \fontsize #-3 \bold \underline "1" c'''^1_\markup \fontsize #-3 \bold \center-column { "1" \underline "2" } f'''^3_\markup \fontsize #-3 \bold \center-column { "3" \underline "(3)" } \bar "|"
    a'''_\markup \fontsize #-3 \bold \underline "(4)" f''' c''' a''^3_\markup \fontsize #-3 \bold \center-column { "4" \underline "1" } f''_\markup \fontsize #-3 \bold \underline "(4)" c'' \clef alto a'_2 f' c' \bar "||"
    \break

    % 10.3
    \clef alto \key a \major
    \textMark \markup \italic "3.  A   ·   Augmented"
    a4^1_1 cis'_1 eis'_4 a'_\markup \fontsize #-3 \bold \center-column { "2" "D" } \clef treble cis''_\markup \fontsize #-3 \bold \center-column { "1" "(3)" } eis''^\markup \fontsize #-3 \bold "A"_\markup \fontsize #-3 \bold \center-column { "4" \underline "(3)" } a''_\markup \fontsize #-3 \bold \center-column { "2" "A" } cis'''^1_1 eis'''^3_3 \bar "|"
    a''' eis''' cis''' a''^3_2 eis''_\markup \fontsize #-3 \bold \center-column { "4" \underline "(3)" "(D)" } cis''_1 \clef alto a'^\markup \fontsize #-3 \bold "D"_2 eis'_4 cis'_1 \bar "||"
    \break

    % 10.4
    \clef alto \key a \major
    \textMark \markup \italic "4.  A   ·   Relative minor six"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } cis'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(3)" } fis' a'_\markup \fontsize #-3 \bold \underline "1" \clef treble cis''_1 fis'' a''_\markup \fontsize #-3 \bold \underline "(1)" cis'''^1_1 fis'''^3_3 \bar "|"
    a''' fis''' cis''' a''^3_\markup \fontsize #-3 \bold \center-column { "4" \underline "(1)" } fis''_\markup \fontsize #-3 \bold \underline "(4)" cis'' \clef alto a'_2 fis' cis' \bar "||"
    \break

    % 10.5
    \clef alto \key a \major
    \textMark \markup \italic "5.  A   ·   Dominant seventh"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } cis'_3 \parenthesize e' g'^\markup \fontsize #-3 \bold \center-column { "G" "2" }_1 a' \clef treble cis''^\markup \fontsize #-3 \bold \center-column { "D" "1" } \parenthesize e''_1 g''^4_2 a''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_1 cis'''^1_1 \parenthesize e''' g'''^3_3 \bar "|"
    a'''_4 g''' \parenthesize e''' cis'''^1_1 a''^2_\markup \fontsize #-3 \bold \center-column { "4" "A" } g''^\markup \fontsize #-3 \bold \center-column { "D" "4" }_3 \parenthesize e'' cis''^1_\markup \fontsize #-3 \bold \center-column { "3" "D" } \clef alto a'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_1 g'_\markup \fontsize #-3 \bold \center-column { "4" "G" } \parenthesize e'_2 cis'^\markup \fontsize #-3 \bold \center-column { "C" "3" }_1 \bar "||"
    \break

    % 10.6
    \clef alto \key a \major
    \textMark \markup \italic "6.  A   ·   Subdominant six-four"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } d'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(3)" } fis' a'_\markup \fontsize #-3 \bold \underline "1" \clef treble d''_\markup \fontsize #-3 \bold \center-column { "1" \underline "4" } fis'' a''_\markup \fontsize #-3 \bold \underline "(1)" d'''^1_1 fis''' \bar "|"
    a''' fis''' d''' a''^3_\markup \fontsize #-3 \bold \center-column { "4" \underline "(1)" } fis''_\markup \fontsize #-3 \bold \underline "(4)" d'' \clef alto a' fis' d' \bar "||"
    \break

    % 10.7
    \clef alto \key a \major
    \textMark \markup \italic "7.  A   ·   Minor subdominant six-four"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } d'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(3)" } f' a'_\markup \fontsize #-3 \bold \underline "1" \clef treble d''_1 f'' a''_\markup \fontsize #-3 \bold \underline "(1)" d'''^1_1 f''' \bar "|"
    a''' f''' d''' a''^3_\markup \fontsize #-3 \bold \center-column { "4" \underline "(1)" } f''_\markup \fontsize #-3 \bold \underline "(4)" d'' \clef alto a' f' d' \bar "||"
    \break

    % 10.8
    \clef alto \key a \major
    \textMark \markup \italic "8.  A   ·   4–3 suspension"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" \underline "(2)" } d'_1 e' a' \clef treble d''_1 e'' a'' d'''^1_1 e''' \bar "|"
    a''' e''' d''' a''^3_4 e'' d'' \clef alto a' e'_1 d' \bar "||"
    \break

    % 10.9
    \clef alto \key a \major
    \textMark \markup \italic "9.  A   ·   Major"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } cis'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(3)" } e' a'_\markup \fontsize #-3 \bold \underline "1" \clef treble cis''_1 e''^2 a''_\markup \fontsize #-3 \bold \underline "(1)" cis'''^1_1 e''' \bar "|"
    a''' e''' cis''' a''^3_\markup \fontsize #-3 \bold \center-column { "4" \underline "(1)" } e''_\markup \fontsize #-3 \bold \underline "(1)" cis'' \clef alto a' e'_1 cis' \bar "||"
    \break

    % 10.10
    \clef alto \key bes \major
    \textMark \markup \italic "10.  Diminished seventh of B♭"
    a4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_1 c'^2_3 ees'_1 \parenthesize ges'_3 a'_1 \clef treble c''_3 ees''_1 \parenthesize ges''_3 a''_1 c'''^1_3 ees'''_1 \parenthesize ges'''_3 \bar "|"
    a'''_4 \parenthesize ges'''_3 ees'''_1 c'''_4 a''^2_3 \parenthesize ges''^\markup \fontsize #-3 \bold \circle "R"_1 ees''_4 c''_2 \clef alto a'_0 \parenthesize ges'_3 ees'_1 c'_3 \bar "||"
  }
}
