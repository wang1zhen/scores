\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 8.1
    \clef alto \key g \major
    \textMark \markup \italic "1.  G   ·   Minor"
    g4^1_0 bes_\markup \fingerRows "1" "2" d' g'_\markup \fingerRows "" "1" bes'_1 \clef treble d''^\markup \fontsize #-3 \bold "(2)" g''_\markup \fingerRows "" "1" bes''^1_\markup \fingerRows "1" "2" d'''_\markup \fingerRows "" "3" \bar "|"
    g'''_\markup \fingerRows "" "4" d''' bes'' g''^3_\markup \fingerRows "4" "1" d''_\markup \fingerRows "" "1" \clef alto bes' g'_\markup \fingerRows "" "2" d'_\markup \fingerRows "0" "1" bes_1 \bar "||"
    \break

    % 8.2
    \clef alto \key g \major
    \textMark \markup \italic "2.  G   ·   Flat submediant six"
    g4^1_\markup \fingerRows "0" "0 (3)" bes_\markup \fingerRows "1" "2" ees'_4 g'_\markup \fingerRows "" "1" bes'_1 \clef treble ees'' g''_\markup \fingerRows "" "1" bes''^1_\markup \fingerRows "1" "2" ees'''^3_\markup \fingerRows "3" "3" \bar "|"
    g''' ees''' bes'' g''^3_\markup \fingerRows "2" "1" ees''_\markup \fingerRows "" "4" \clef alto bes' g'_2 ees' bes \bar "||"
    \break

    % 8.3
    \clef alto \key g \major
    \textMark \markup \italic "3.  G   ·   Augmented"
    g4^1_0 b^4_1 dis'^2_4 g'_\markup \fontsize #-3 \bold "D" b'^\markup \fontsize #-3 \bold \center-column { "D" "1" }_1 \clef treble dis''^\markup \fontsize #-3 \bold "A"_4 g'' b''^1_1 dis'''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_\markup \fingerRows "3" "2" \bar "|"
    g'''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" }_\markup \fingerRows "4" "3" dis''' b'' g''^3_2 dis''_\markup \fontsize #-3 \bold \center-column { "4" "D" } \clef alto b'_1 g'_2 dis'_4 b_1 \bar "||"
    \break

    % 8.4
    \clef alto \key g \major
    \textMark \markup \italic "4.  G   ·   Relative minor six"
    g4^1_\markup \fingerRows "0" "0" b_\markup \fingerRows "1" "2" e'_4 g'_\markup \fingerRows "" "1" b'_1 \clef treble e'' g''_\markup \fingerRows "" "1" b''^1_\markup \fingerRows "1" "2" e'''^3_3 \bar "|"
    g''' e''' b'' g''^3_\markup \fingerRows "2" "1" e''_\markup \fingerRows "" "4" \clef alto b' g'_2 e' b \bar "||"
    \break

    % 8.5
    \clef alto \key g \major
    \textMark \markup \italic "5.  Dominant Seventh of C"
    g4^1_2 b_4 \parenthesize d'_2 f'^2_4 g'^4_1 \clef treble b'^2_1 \parenthesize d''_3 f''^\markup \fontsize #-3 \bold \center-column { "A" "1" }_1 g''_2 b''^1_1 \parenthesize d'''_2 f'''^3_3 \bar "|"
    g'''_4 f''' \parenthesize d''' b''^1 g''^2_4 f''_2 \parenthesize d''_3 b'^\markup \fontsize #-3 \bold \center-column { "D" "2" }_1 \clef alto g'^\markup \fontsize #-3 \bold \center-column { "G" "4" }_1 f'^2_4 \parenthesize d'_2 b^\markup \fontsize #-3 \bold \center-column { "C" "3" }_4 \bar "||"
    \break

    % 8.6
    \clef alto \key g \major
    \textMark \markup \italic "6.  G   ·   Subdominant six-four"
    g4^1_\markup \fingerRows "0" "0" c'_\markup \fingerRows "1" "3" e' g'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_\markup \fingerRows "" "1" \clef treble c''_1 e'' g''_\markup \fingerRows "" "1" c'''^1_\markup \fingerRows "1" "2" e'''_\markup \fingerRows "" "3" \bar "|"
    g'''_4 e''' c''' g''^3_\markup \fingerRows "4" "1" e''_\markup \fingerRows "" "4" c'' \clef alto g' e' c' \bar "||"
    \break

    % 8.7
    \clef alto \key g \major
    \textMark \markup \italic "7.  G   ·   Minor subdominant six-four"
    g4^1_\markup \fingerRows "0" "0" c'_\markup \fingerRows "1" "3" ees' g'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" }_\markup \fingerRows "" "1" \clef treble c''_1 ees'' g''_\markup \fingerRows "" "1" c'''^1_1 ees''' \bar "|"
    g''' ees''' c''' g''^3_\markup \fingerRows "4" "1" ees''_\markup \fingerRows "" "4" c'' \clef alto g' ees' c' \bar "||"
    \break

    % 8.8
    \clef alto \key g \major
    \textMark \markup \italic "8.  G with Four-three Suspension"
    g4^1_0 c'_1 d' g' \clef treble c''_1 d'' g'' c'''^1_1 d''' \bar "|"
    g'''_4 d''' c''' g''^3_4 d'' c'' \clef alto g' d' c' \bar "||"
    \break

    % 8.9
    \clef alto \key g \major
    \textMark \markup \italic "9.  G   ·   Major"
    g4^1_\markup \fingerRows "0" "2" b_\markup \fingerRows "1" "4" d' g'_\markup \fingerRows "" "1" b'_1 \clef treble d''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } g''_\markup \fingerRows "" "1" b''^1_\markup \fingerRows "1" "2" d''' \bar "|"
    g''' d''' b'' g''^3_\markup \fingerRows "4" "1" d''_\markup \fingerRows "" "1" \clef alto b' g' d'_0 b_1 \bar "||"
    \break

    % 8.10
    \clef alto \key aes \major
    \textMark \markup \italic "10.  Diminished (Seventh) of A♭"
    g4^1_2 bes^2_4 des'_1 \parenthesize e'_3 g'_1 bes'_1 \clef treble des''_3 \parenthesize e''_4 g''_2 bes''^1_1 des'''^3_2 \parenthesize e'''_3 \bar "|"
    g'''_4 \parenthesize e'''!_3 des'''_2 bes''_1 g''^2_4 \parenthesize e''_2 des''_4 \clef alto bes'_3 g'_1 \parenthesize e'_3 des'_1 bes_4 \bar "||"
  }
}
