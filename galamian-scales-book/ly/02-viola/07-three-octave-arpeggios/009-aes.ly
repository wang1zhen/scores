\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 9.1
    \clef alto \key aes \major
    \textMark \markup \italic "1.  A♭   ·   Minor"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" \underline "(2)" "(C)" } ces'_1 ees' aes' \clef treble ces''_1 ees''^2 aes'' ces'''^1_1 ees''' \bar "|"
    aes''' ees''' ces''' aes''^3_4 ees'' ces'' \clef alto aes' ees'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(2)" "(G)" } ces' \bar "||"
    \break

    % 9.2
    \clef alto \key aes \major
    \textMark \markup \italic "2.  A♭   ·   Flat submediant six"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } ces'_1 fes' aes' \clef treble ces''_1 fes'' aes'' ces'''^1_1 fes'''^3_3 \bar "|"
    aes''' fes''' ces''' aes''^3_4 fes'' ces'' \clef alto aes'_2 fes' ces' \bar "||"
    \break

    % 9.3
    \clef alto \key aes \major
    \textMark \markup \italic "3.  A♭   ·   Augmented"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } c'_1 e'^\markup \fontsize #-3 \bold "(2)"_4 aes'^4_\markup \fontsize #-3 \bold \center-column { "2" "D" } \clef treble c''_1 e''^\markup \fontsize #-3 \bold \center-column { "A" "1" }_4 aes''_2 c'''^1_\markup \fontsize #-3 \bold \center-column { "1" "A" } e'''^3_3 \bar "|"
    aes'''^4_4 e''' c''' aes''^3_2 e''^1_4 c''^2_\markup \fontsize #-3 \bold \center-column { "1" "D" } \clef alto aes'_2 e'_4 c'_1 \bar "||"
    \break

    % 9.4
    \clef alto \key aes \major
    \textMark \markup \italic "4.  A♭   ·   Relative minor six"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" \underline "(2)" "(C)" } c'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(4)" } f' aes' \clef treble c''_1 f'' aes'' c'''^1_1 f'''^3_3 \bar "|"
    aes''' f''' c''' aes''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } f'' c'' \clef alto aes'_2 f' c' \bar "||"
    \break

    % 9.5
    \clef alto \key aes \major
    \textMark \markup \italic "5.  A♭   ·   Dominant seventh"
    aes4^1_\markup \fontsize #-3 \bold \center-column { "2" "C" } c'_4 \parenthesize ees'_2 ges'^2_4 aes'^4_1 \clef treble c''_\markup \fontsize #-3 \bold \center-column { "1" "D" } \parenthesize ees''_3 ges''^1_\markup \fontsize #-3 \bold \center-column { "1" "A" } aes''_2 c'''^1_1 \parenthesize ees'''_2 ges'''^\markup \fontsize #-3 \bold \center-column { "C" "3" }_3 \bar "|"
    aes'''_4 ges'''_3 \parenthesize ees'''_2 c'''^1_1 aes''^2_4 ges''_3 \parenthesize ees''_1 c''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_3 \clef alto aes'^\markup \fontsize #-3 \bold "G"_1 ges'^2_4 \parenthesize ees'_2 c'^\markup \fontsize #-3 \bold \center-column { "C" "3" }_4 \bar "||"
    \break

    % 9.6
    \clef alto \key aes \major
    \textMark \markup \italic "6.  A♭   ·   Subdominant six-four"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" \underline "(2)" "(C)" } des'_1 f' aes'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_\markup \fontsize #-3 \bold \underline "(1)" \clef treble des''_\markup \fontsize #-3 \bold \center-column { "1" \underline "(4)" } f'' aes'' des'''^1_1 f''' \bar "|"
    aes''' f''' des''' aes''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } f'' des'' \clef alto aes' f' des' \bar "||"
    \break

    % 9.7
    \clef alto \key aes \major
    \textMark \markup \italic "7.  A♭   ·   Minor subdominant six-four"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" \underline "(2)" "(C)" } des'_1 fes' aes'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_\markup \fontsize #-3 \bold \underline "(1)" \clef treble des''_\markup \fontsize #-3 \bold \center-column { "1" \underline "(4)" } fes'' aes'' des'''^1_1 fes''' \bar "|"
    aes''' fes''' des''' aes''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } fes'' des'' \clef alto aes' fes' des' \bar "||"
    \break

    % 9.8
    \clef alto \key aes \major
    \textMark \markup \italic "8.  A♭   ·   4–3 suspension"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" } des'_1 ees' aes' \clef treble des''_\markup \fontsize #-3 \bold \center-column { "1" "(4)" \underline "(4)" } ees'' aes'' des'''^1_1 ees''' \bar "|"
    aes''' ees''' des''' aes''^3_4 ees'' des'' \clef alto aes' ees' des' \bar "||"
    \break

    % 9.9
    \clef alto \key aes \major
    \textMark \markup \italic "9.  A♭   ·   Major"
    aes4^\markup \fontsize #-3 \bold \center-column { "C" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "G" \underline "(2)" "(C)" } c'_\markup \fontsize #-3 \bold \center-column { "1" \underline "(4)" } ees' aes' \clef treble c''_1 ees''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } aes'' c'''^1_1 ees''' \bar "|"
    aes''' ees''' c''' aes''^3_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } ees'' c'' \clef alto aes' ees'_1 c' \bar "||"
    \break

    % 9.10
    \clef alto \key a \major
    \textMark \markup \italic "10.  Diminished seventh of A"
    gis4^1_\markup \fontsize #-3 \bold \center-column { "2" "C" } b^2_4 d'_1 \parenthesize f'_3 gis'_1 b'_1 \clef treble d''_3 \parenthesize f''_4 gis''_2 b''^1_1 d'''_2 \parenthesize f'''_3 \bar "|"
    gis'''_4 \parenthesize f''' d''' b'' gis''^2_4 \parenthesize f''^\markup \fontsize #-3 \bold \circle "R"_2 d''_4 \clef alto b'_3 gis'_1 \parenthesize f'_3 d'_1 b_4 \bar "||"
  }
}
