\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 11.1
    \clef treble \key f \major
    \textMark \markup \italic "1.  F   ·   Minor"
    f'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } aes'_1 c'' f'' aes''_1 c'''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } \ottava #1 f''' aes'''^1_1 c''''^2_3 \bar "|"
    f''''^3_4 c'''' aes''' f'''^3_4 \ottava #0 c''' aes'' f''_1 c'' aes' \bar "||"
    \break

    % 11.2
    \clef treble \key f \major
    \textMark \markup \italic "2.  F   ·   Flat submediant six"
    f'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_1 aes'_1 des'' f'' aes''_1 des''' \ottava #1 f''' aes'''^1_1 des''''^\markup \fontsize #-3 \bold \center-column { "(2)" "3" }_3 \bar "|"
    f''''^\markup \fontsize #-3 \bold \center-column { "(3)" "4" }_4 des'''' aes''' f'''^3_4 \ottava #0 des''' aes'' f''_2 des'' aes' \bar "||"
    \break

    % 11.3
    \clef treble \key f \major
    \textMark \markup \italic "3.  F   ·   Augmented"
    f'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } a'_1 cis''_4 f''_\markup \fontsize #-3 \bold \center-column { "2" "A" } a''_1 cis'''^1_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } \ottava #1 f'''_\markup \fontsize #-3 \bold \center-column { "2" "E" } a'''^1_1 cis''''^2_2 \bar "|"
    f''''^3_3 cis'''' a''' f'''^3_2 \ottava #0 cis'''_\markup \fontsize #-3 \bold \center-column { "4" "(3)" "A" } a''_1 f''_2 cis''_\markup \fontsize #-3 \bold \center-column { "4" "D" } a'_1 \bar "||"
    \break

    % 11.4
    \clef treble \key f \major
    \textMark \markup \italic "4.  F   ·   Relative minor six"
    f'4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "1" "D" } a'_1 d'' f'' a''_1 d''' \ottava #1 f''' a'''^1_1 d''''^2_3 \bar "|"
    f''''^3_4 d'''' a''' f'''^3_4 \ottava #0 d''' a'' f''_2 d'' a' \bar "||"
    \break

    % 11.5
    \clef treble \key f \major
    \textMark \markup \italic "5.  F   ·   Dominant seventh"
    f'4^1_1 a'_1 ees''^\markup \fontsize #-3 \bold \center-column { "D" "2" }_4 f''_2 a''^\markup \fontsize #-3 \bold \center-column { "A" "1" }_1 ees'''^4_4 \ottava #1 f'''^\markup \fontsize #-3 \bold \center-column { "E" "2" }_2 a'''^1_1 ees''''^2_3 \bar "|"
    f''''^3_4 ees'''' a'''^1_1 f''' \ottava #0 ees'''^2_2 a''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_4 f''^1_1 ees''^\markup \fontsize #-3 \bold \center-column { "D" "3" }_\markup \fontsize #-3 \bold \center-column { "2" "D" } a'^\markup \fontsize #-3 \bold \center-column { "G" "3" }_4 \bar "||"
    \break

    % 11.6
    \clef treble \key f \major
    \textMark \markup \italic "6.  F   ·   Subdominant six-four"
    f'4^1_1 bes'_1 d'' f''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } bes''_1 d''' \ottava #1 f''' bes'''^1_1 d''''^2_2 \bar "|"
    f''''^3_3 d'''' bes''' f'''^3_4 \ottava #0 d''' bes'' f'' d'' bes' \bar "||"
    \break

    % 11.7
    \clef treble \key f \major
    \textMark \markup \italic "7.  F   ·   Minor subdominant six-four"
    f'4^1_\markup \fontsize #-3 \bold \center-column { "1" "D" } bes'_1 des'' f''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } bes''_1 des''' \ottava #1 f''' bes'''^1_1 des''''^2_2 \bar "|"
    f''''^3_3 des'''' bes''' f'''^3_4 \ottava #0 des''' bes'' f'' des''_2 bes' \bar "||"
    \break

    % 11.8
    \clef treble \key f \major
    \textMark \markup \italic "8.  F   ·   4–3 suspension"
    f'4^1 bes'_1 c'' f'' bes''_1 c''' \ottava #1 f''' bes'''^1_1 c'''' \bar "|"
    f''''^3_3 c''''^2_2 bes''' f'''^3_4 \ottava #0 c''' bes'' f'' c''_1 bes' \bar "||"
    \break

    % 11.9
    \clef treble \key f \major
    \textMark \markup \italic "9.  F   ·   Major"
    f'4^1 a'_1 c'' f'' a''_1 c'''^2 \ottava #1 f''' a'''^1_1 c''''^2_\markup \fontsize #-3 \bold \center-column { "2" "(3)" } \bar "|"
    f''''^3_\markup \fontsize #-3 \bold \center-column { "3" "(4)" } c'''' a''' f'''^3_4 \ottava #0 c''' a'' f'' c''_1 a' \bar "||"
    \break

    % 11.10
    \clef treble \key fis \major
    \textMark \markup \italic "10.  Diminished seventh of F♯"
    eis'4^\markup \fontsize #-3 \bold "G"_\markup \fontsize #-3 \bold \center-column { "1" "D" } gis'^2_1 b' eis'' gis''_1 b'' \ottava #1 eis''' gis'''^1_1 b'''^2 \bar "|"
    eis''''^3_4 b''' gis''' eis'''^2_2 \ottava #0 b'' gis'' eis''_2 b' gis' \bar "||"
  }
}
