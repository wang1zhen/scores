\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 1.1
    \clef alto \key c \major
    \textMark \markup \italic "1.  C   ·   Minor"
    c4 ees^2_\markup \fingerRows "1" "2" g^0_3 c'^1_\markup \fingerRows "" "1" ees' g' \clef treble c''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fingerRows "" "1 D" ees'' g''_1 \bar "|"
    c''' g'' ees''_\markup \fingerRows "3 A" "3 D" c'' \clef alto g'^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_\markup \fingerRows "" "1" ees' c' g^0_\markup \fingerRows "" "0" ees \bar "||"
    \break

    % 1.2
    \clef alto \key c \major
    \textMark \markup \italic "2.  C   ·   Flat submediant six"
    c4 ees^2_\markup \fingerRows "1 R" "2" aes c'^1_\markup \fingerRows "" "1" ees' aes' \clef treble c''^1_\markup \fingerRows "" "1" ees'' aes''_\markup \fontsize #-3 \bold \center-column { "2" "A" } \bar "|"
    c''' aes'' ees''_\markup \fingerRows "3 A" "3 D" c'' \clef alto aes'^4_\markup \fingerRows "" "2" ees' c' aes_\markup \fingerRows "" "1" ees \bar "||"
    \break

    % 1.3
    \clef alto \key c \major
    \textMark \markup \italic "3.  C   ·   Augmented"
    c4 e^3_1 gis_4 c'^1 e'^4_\markup \fontsize #-3 \bold \center-column { "1" "G" } gis'^2_4 \clef treble c''^1_2 e''^3_\markup \fontsize #-3 \bold \center-column { "1" "A" } gis''_3 \bar "|"
    c'''_4 gis'' e''^3_1 c''_2 \clef alto gis'^2 e'^4_1 c'^1_2 gis e^1 \bar "||"
    \break

    % 1.4
    \clef alto \key c \major
    \textMark \markup \italic "4.  C   ·   Relative minor six"
    c4 e^2_\markup \fingerRows "1" "2" a c'^1_\markup \fingerRows "" "1" e' a' \clef treble c''^1_\markup \fingerRows "" "1" e''_1 a''_3 \bar "|"
    c'''^4_\markup \fingerRows "4" "4" a'' e''_\markup \fingerRows "" "3 D" c''_\markup \fingerRows "" "1" \clef alto a'^4_\markup \fingerRows "" "2" e' c' a_\markup \fingerRows "" "1" e \bar "||"
    \break

    % 1.5
    \clef alto \key c \major
    \textMark \markup \italic "5.  Dominant Seventh of F"
    c4 e^3_2 \parenthesize g_0 bes^2_2 c'^1_3 e'_\markup \fontsize #-3 \bold \center-column { "1" "D" } \parenthesize g'_1 bes'^2_3 \clef treble c''^1_\markup \fontsize #-3 \bold \center-column { "4" "D" } e''_\markup \fontsize #-3 \bold \center-column { "2" "A" } \parenthesize g''_1 bes''^2_3 \bar "|"
    c''' bes'' \parenthesize g'' e''^\markup \fontsize #-3 \bold \center-column { "D" "3" }_\markup \fontsize #-3 \bold \center-column { "4" "A" } c''_2 \clef alto bes'^2_1 \parenthesize g'_3 e'^3_1 c' bes^2 \parenthesize g e^3 \bar "||"
    \break

    % 1.6
    \clef alto \key c \major
    \textMark \markup \italic "6.  C   ·   Subdominant six-four"
    c4 f^2_\markup \fingerRows "1" "3" a c'_\markup \fingerRows "" "1" f' a' \clef treble c''_\markup \fingerRows "" "1" f''^1_\markup \fingerRows "" "1" a'' \bar "|"
    c''' a'' f'' c''^1 \clef alto a'_2 f' c' a_\markup \fingerRows "" "1" f \bar "||"
    \break

    % 1.7
    \clef alto \key c \major
    \textMark \markup \italic "7.  C   ·   Minor subdominant six-four"
    c4 f^2_\markup \fingerRows "1" "3" aes c'_\markup \fingerRows "" "1" f' aes' \clef treble c''_1 f''^1 aes'' \bar "|"
    c''' aes'' f'' c''^1 \clef alto aes'_2 f' c' aes_\markup \fingerRows "" "1" f \bar "||"
    \break

    % 1.8
    \clef alto \key c \major
    \textMark \markup \italic "8.  C with Four-three Suspension"
    c4 f^2_1 g c' f' g' \clef treble c''_1 f''^1 g'' \bar "|"
    c''' g'' f'' c''^1 \clef alto g'_1 f' c' g f \bar "||"
    \break

    % 1.9
    \clef alto \key c \major
    \textMark \markup \italic "9.  C   ·   Major"
    c4 e^2_\markup \fingerRows "1" "2" g^0_\markup \fingerRows "" "0" c'^1_\markup \fingerRows "" "1" e'_1 g' \clef treble c''^1_\markup \fingerRows "" "1" e'' g'' \bar "|"
    c''' g'' e'' c'' \clef alto g'^\markup \fontsize #-3 \bold \center-column { "(1)" "3" }_\markup \fingerRows "" "1" e' c'_2 g^0_\markup \fingerRows "" "0" e \bar "||"
    \break

    % 1.10
    \clef alto \key des \major
    \textMark \markup \italic "10.  Diminished (Seventh) of D♭"
    c4 ees_2 ges^4_4 \parenthesize a_1 c'_3 ees'_1 ges'^1_2 \parenthesize a'_0 \clef treble c''_\markup \fontsize #-3 \bold \center-column { "2" "A" } ees''_1 ges''^1_2 \parenthesize a''_3 \bar "|"
    c'''_4 \parenthesize a''_3 ges''_2 ees''^4_1 c''_2 \clef alto \parenthesize a'_0 ges'_3 ees'_1 c'_3 \parenthesize a_1 ges_4 ees_2 \bar "||"
  }
}
