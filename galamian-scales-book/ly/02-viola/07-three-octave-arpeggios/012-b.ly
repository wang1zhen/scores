\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 12.1
    \clef alto \key b \major
    \textMark \markup \italic "1.  B   ·   Minor"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } d'_1 fis' b' \clef treble d''_1 fis''^2 b'' d'''^1_1 fis'''^2 \bar "|"
    b'''^3_4 fis''' d''' b''^3_4 fis'' d'' \clef alto b' fis'_\markup \fontsize #-3 \bold \center-column { "1" \underline "2" "(G)" } d' \bar "||"
    \break

    % 12.2
    \clef alto \key b \major
    \textMark \markup \italic "2.  B   ·   Flat submediant six"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } d'_1 g' b' \clef treble d''_1 g'' b'' d'''^1_1 g'''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_3 \bar "|"
    b'''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" } g''' d''' b''^3_4 g'' d'' \clef alto b'_2 g' d' \bar "||"
    \break

    % 12.3
    \clef alto \key b \major
    \textMark \markup \italic "3.  B   ·   Augmented"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } dis'_1 fisis'_4 b'_\markup \fontsize #-3 \bold \center-column { "2" "D" } \clef treble dis''_1 fisis''^1_\markup \fontsize #-3 \bold \center-column { "4" "(3)" \underline "(3)" } b''_\markup \fontsize #-3 \bold \center-column { "2" "A" } dis'''^1_1 fisis'''^2_2 \bar "|"
    b'''^3_3 fisis''' dis''' b''^3_2 fisis''_\markup \fontsize #-3 \bold \center-column { "4" \underline "(3)" "D" } dis''_1 \clef alto b'_2 fisis'_\markup \fontsize #-3 \bold \center-column { "4" "G" } dis'_1 \bar "||"
    \break

    % 12.4
    \clef alto \key b \major
    \textMark \markup \italic "4.  B   ·   Relative minor six"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } dis'_1 gis' b' \clef treble dis''_1 gis'' b'' dis'''^1_1 gis'''^\markup \fontsize #-3 \bold \center-column { "(3)" "2" }_3 \bar "|"
    b'''^\markup \fontsize #-3 \bold \center-column { "(4)" "3" }_4 gis''' dis''' b''^3_4 gis'' dis'' \clef alto b'_2 gis'_\markup \fontsize #-3 \bold \center-column { \underline "3" "(G)" } dis' \bar "||"
    \break

    % 12.5
    \clef alto \key b \major
    \textMark \markup \italic "5.  B   ·   Dominant seventh"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } dis'_4 \parenthesize fis'_2 a'^\markup \fontsize #-3 \bold \center-column { "G" "2" }_4 b' \clef treble dis''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_1 \parenthesize fis''_1 a''^4_1 b''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_2 dis'''^1_1 \parenthesize fis'''_2 a'''^2_3 \bar "|"
    b'''^3_4 a''' \parenthesize fis''' dis'''^1_1 b''^2_4 a''^\markup \fontsize #-3 \bold \center-column { "D" "4" }_3 \parenthesize fis''_1 dis''^1_\markup \fontsize #-3 \bold \center-column { "3" "D" } \clef alto b'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_1 a'_\markup \fontsize #-3 \bold \center-column { "4" "G" } \parenthesize fis'_1 dis'^\markup \fontsize #-3 \bold \center-column { "C" "3" }_4 \bar "||"
    \break

    % 12.6
    \clef alto \key b \major
    \textMark \markup \italic "6.  B   ·   Subdominant six-four"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } e'_1 gis' b'^2 \clef treble e''_1 gis'' b'' e'''^1_1 gis'''^2_\markup \fontsize #-3 \bold \center-column { "2" \underline "(3)" } \bar "|"
    b'''^3_\markup \fontsize #-3 \bold \center-column { "3" \underline "(4)" } gis''' e''' b''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } gis'' e'' \clef alto b' gis'_2 e' \bar "||"
    \break

    % 12.7
    \clef alto \key b \major
    \textMark \markup \italic "7.  B   ·   Minor subdominant six-four"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } e'_1 g' b'^2 \clef treble e''_1 g'' b'' e'''^1_1 g'''^2_\markup \fontsize #-3 \bold \center-column { "2" \underline "(3)" } \bar "|"
    b'''^3_\markup \fontsize #-3 \bold \center-column { "3" \underline "(4)" } g''' e''' b''^3_4 g'' e'' \clef alto b' g'_2 e' \bar "||"
    \break

    % 12.8
    \clef alto \key b \major
    \textMark \markup \italic "8.  B   ·   4–3 suspension"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } e'_1 fis' b' \clef treble e''_1 fis'' b'' e'''^1_1 fis''' \bar "|"
    b'''^3_3 fis'''^2_2 e''' b''^3_4 fis'' e'' \clef alto b' fis'_1 e' \bar "||"
    \break

    % 12.9
    \clef alto \key b \major
    \textMark \markup \italic "9.  B   ·   Major"
    b4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" \underline "(2)" "(C)" } dis'_1 fis' b' \clef treble dis''_1 fis''^2 b'' dis'''^1_1 fis'''^2_\markup \fontsize #-3 \bold "(2)" \bar "|"
    b'''^3_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } fis''' dis''' b''^3_4 fis'' dis'' \clef alto b' fis'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(G)" } dis'_\markup \fontsize #-3 \bold \center-column { \underline "4" "(C)" } \bar "|"
    \once \override NoteHead.duration-log = #0 e'1_\markup \fontsize #-3 \bold \underline "(4)" \bar "|."
  }
}
