\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 7.1
    \clef alto \key fis \major
    \textMark \markup \italic "1.  F♯   ·   Minor"
    fis4^1_2 a cis' fis' a'_1 \clef treble cis''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } fis'' a''^1_1 cis''' \bar "|"
    fis'''^4 cis''' a'' fis''^3_4 cis'' \clef alto a' fis' cis' a \bar "||"
    \break

    % 7.2
    \clef alto \key fis \major
    \textMark \markup \italic "2.  F♯   ·   Flat submediant six"
    fis4^1_2 a d' fis'^1 a'_\markup \fontsize #-3 \bold \center-column { "1" "(3)" \underline "(3)" } \clef treble d'' fis''^1 a''_1 d'''_3 \bar "|"
    fis'''_4 d''' a'' fis'' d''^2 \clef alto a' fis' d'^2 a \bar "||"
    \break

    % 7.3
    \clef alto \key fis \major
    \textMark \markup \italic "3.  F♯   ·   Augmented"
    fis4^1_2 ais^4_1 cisis'^2_3 fis'^\markup \fontsize #-3 \bold \center-column { "G" "1" }_1 ais'^4_1 \clef treble cisis''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_4 fis''^1_2 ais''^3_1 cisis'''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_3 \bar "|"
    fis'''_4 cisis''' ais'' fis''^2_\markup \fontsize #-3 \bold \center-column { "4" "A" } cisis''^2_\markup \fontsize #-3 \bold \center-column { "2" "D" } \clef alto ais'^4_4 fis'^1_1 cisis'^2_3 ais^4_1 \bar "||"
    \break

    % 7.4
    \clef alto \key fis \major
    \textMark \markup \italic "4.  F♯   ·   Relative minor six"
    fis4^1_2 ais^3 dis' fis' ais'_1 \clef treble dis'' fis''^1 ais''_1 dis'''_3 \bar "|"
    fis''' dis''' ais'' fis''_4 dis''^2 \clef alto ais' fis' dis' ais \bar "||"
    \break

    % 7.5
    \clef alto \key fis \major
    \textMark \markup \italic "5.  F♯   ·   Dominant seventh"
    fis4^1_2 ais_4 \parenthesize cis'_2 e'^2_4 fis'^\markup \fontsize #-3 \bold \center-column { "G" "1" } ais'_1 \parenthesize cis''_3 \clef treble e''^2_1 fis''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 ais''_1 \parenthesize cis'''_2 e'''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_3 \bar "|"
    fis'''^\markup \fontsize #-3 \bold "(4)"_4 e'''_3 \parenthesize cis'''_2 ais''^\markup \fontsize #-3 \bold \center-column { "D" "3" }_1 fis''_4 e''^2_3 \clef alto \parenthesize cis''_1 ais'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_3 fis'_1 e'^2_4 \parenthesize cis'_2 ais^3_4 \bar "||"
    \break

    % 7.6
    \clef alto \key fis \major
    \textMark \markup \italic "6.  F♯   ·   Subdominant six-four"
    fis4^1_2 b dis' fis'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } b'_1 \clef treble dis'' fis'' b''^1_1 dis''' \bar "|"
    fis''' dis''' b'' fis''^3_4 dis'' \clef alto b' fis' dis' b \bar "||"
    \break

    % 7.7
    \clef alto \key fis \major
    \textMark \markup \italic "7.  F♯   ·   Minor subdominant six-four"
    fis4^1_2 b d' fis'^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } b'_1 \clef treble d'' fis'' b''^1_1 d''' \bar "|"
    fis''' d''' b'' fis''^3_4 d'' \clef alto b' fis' d' b \bar "||"
    \break

    % 7.8
    \clef alto \key fis \major
    \textMark \markup \italic "8.  F♯   ·   4–3 suspension"
    fis4^\markup \fontsize #-3 \bold \center-column { "1" \circle "R" }_2 b cis' fis' b'_1 \clef treble cis'' fis'' b''^1_1 cis''' \bar "|"
    fis''' cis''' b'' fis''^3_4 cis'' \clef alto b' fis' cis' b \bar "||"
    \break

    % 7.9
    \clef alto \key fis \major
    \textMark \markup \italic "9.  F♯   ·   Major"
    fis4^1_2 ais cis' fis' ais'_\markup \fontsize #-3 \bold \center-column { "1" "(3)" \underline "(3)" } \clef treble cis''^2 fis'' ais''^1_1 cis''' \bar "|"
    fis''' cis''' ais'' fis''^3_4 cis'' \clef alto ais' fis' cis' ais \bar "||"
    \break

    % 7.10
    \clef alto \key g \major
    \textMark \markup \italic "10.  Diminished seventh of G"
    fis4_2 a^2_4 c'_1 \parenthesize ees'_3 fis'_1 a'_1 \clef treble c''_3 \parenthesize ees''_4 fis''_2 a''^1_1 c'''_2 \parenthesize ees'''_3 \bar "|"
    fis'''_4 \parenthesize ees''' c''' a'' fis''^2_4 \parenthesize ees''_2 c''_4 \clef alto a'_3 fis'_1 \parenthesize ees'_3 c'_1 a_4 \bar "||"
  }
}
