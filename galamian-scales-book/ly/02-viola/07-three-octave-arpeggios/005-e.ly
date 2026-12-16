\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 5.1
    \clef alto \key e \major
    \textMark \markup \italic "1.  E   ·   Minor"
    e4^1_2 g b e' g'_1 b'^1 \clef treble e'' g''_1 b''^1 \bar "|"
    e''' b'' g''^2 e''_4 \clef alto b' g'^2 e' b g \bar "||"
    \break

    % 5.2
    \clef alto \key e \major
    \textMark \markup \italic "2.  E   ·   Flat submediant six"
    e4^1_2 g c' e'^1 g'_1 \clef treble c'' e''^1 g''_1 c'''_3 \bar "|"
    e''' c''' g'' e''_4 c''^2 \clef alto g' e' c'^2 g \bar "||"
    \break

    % 5.3
    \clef alto \key e \major
    \textMark \markup \italic "3.  E   ·   Augmented"
    e4^1_2 gis_1 bis^2_3 e'^1 gis'^4_1 bis'^2_4 \clef treble e''^\markup \fontsize #-3 \bold \center-column { "A" "1" } gis''^3_1 bis''^2_3 \bar "|"
    e'''^2_4 bis'' gis'' e''_\markup \fontsize #-3 \bold \center-column { "4" "A" } \clef alto bis'^2 gis'^4_1 e'^1_1 bis^2_3 gis^4_1 \bar "||"
    \break

    % 5.4
    \clef alto \key e \major
    \textMark \markup \italic "4.  E   ·   Relative minor six"
    e4^1_2 gis^3_\markup \fontsize #-3 \bold \center-column { "4" "(1)" } cis'_3 e'^1 gis'_1 \clef treble cis'' e''^1 gis''_1 cis'''_3 \bar "|"
    e''' cis''' gis'' e''_4 cis''^2 \clef alto gis' e' cis'^2 gis \bar "||"
    \break

    % 5.5
    \clef alto \key e \major
    \textMark \markup \italic "5.  E   ·   Dominant seventh"
    e4^1_2 gis_4 \parenthesize b_2 d'^2_4 e'^\markup \fontsize #-3 \bold \center-column { "G" "1" } gis'_1 \parenthesize b'_3 \clef treble d''^2_1 e''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 gis''^3_1 \parenthesize b''_2 d'''^2_3 \bar "|"
    e'''^4 d''' \parenthesize b'' gis''^\markup \fontsize #-3 \bold \center-column { "D" "3" }_3 e''^1 d''^2 \clef alto \parenthesize b' gis'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_1 e'_4 d'^2 \parenthesize b gis^3_4 \bar "||"
    \break

    % 5.6
    \clef alto \key e \major
    \textMark \markup \italic "6.  E   ·   Subdominant six-four"
    e4^1_2 a cis' e' a'_1 \clef treble cis'' e'' a''^1_1 cis''' \bar "|"
    e''' cis''' a'' e''^3_\markup \fontsize #-3 \bold \center-column { "4" "A" } cis'' \clef alto a'_\markup \fontsize #-3 \bold \center-column { "0" \underline "(4)" } e' cis' a \bar "||"
    \break

    % 5.7
    \clef alto \key e \major
    \textMark \markup \italic "7.  E   ·   Minor subdominant six-four"
    e4^1_2 a c' e' a'_1 \clef treble c'' e'' a''^1_1 c''' \bar "|"
    e''' c''' a'' e''^3_4 c'' \clef alto a'_\markup \fontsize #-3 \bold \center-column { "0" \underline "(4)" } e' c' a \bar "||"
    \break

    % 5.8
    \clef alto \key e \major
    \textMark \markup \italic "8.  E   ·   4–3 suspension"
    e4^1_2 a b e' a'_1 b' \clef treble e'' a''^1_1 b'' \bar "|"
    e''' b'' a'' e''^3_4 \clef alto b' a' e' b a \bar "||"
    \break

    % 5.9
    \clef alto \key e \major
    \textMark \markup \italic "9.  E   ·   Major"
    e4^1_2 gis b e' gis'_1 b'^1 \clef treble e'' gis''_1 b''^1 \bar "|"
    e'''_4 b'' gis''^2 e''_4 \clef alto b' gis'^2 e' b gis \bar "||"
    \break

    % 5.10
    \clef alto \key f \major
    \textMark \markup \italic "10.  Diminished seventh of F"
    e4^1_2 g^2_0 bes_2 \parenthesize cis'_4 e' g'_1 bes'_3 \parenthesize cis''_4 \clef treble e''_1 g''^1 bes''_2 \parenthesize cis'''_3 \bar "|"
    e'''^4 \parenthesize cis''' bes'' g'' e''^2_\markup \fontsize #-3 \bold \center-column { "4" "A" } \clef alto \parenthesize cis'' bes' g' e' \parenthesize cis'_4 bes g \bar "||"
  }
}
