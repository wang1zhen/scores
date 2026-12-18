\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 10.11
    \clef treble \key e \major
    \textMark \markup \italic "1.  E   ·   Added second"
    e'4^1_2 fis' gis' b' e''^1 fis'' gis''_1 b'' \ottava #1 e'''^1 fis''' gis'''^1_1 b''' \bar "|"
    e'''' b''' gis''' fis'''^2_3 e''' \ottava #0 b''^\markup \fontsize #-3 \bold \center-column { "E" "4" } gis'' fis''_2 e'' b' gis' fis' \bar "||"
    \break

    % 10.12
    \clef treble \key e \major
    \textMark \markup \italic "2.  E   ·   Dominant seventh"
    e'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 gis' b' d'' e''^1 gis''_1 b'' d'''^\markup \fontsize #-3 \bold "(2)" \ottava #1 e'''^1 gis'''_1 b'''^1_2 d''''^2_3 \bar "|"
    e''''^3_4 d'''' b'''_2 gis'''^3_1 e'''_4 \ottava #0 d'''^4 b'' gis''^1 e''^0 d'' b' gis' \bar "||"
    \break

    % 10.13
    \clef treble \key e \major
    \textMark \markup \italic "3.  E   ·   Diminished seventh"
    e'4^1_2 g' ais'^4 cis'' e''^1 g''_1 ais''^4_3 cis'''_4 \ottava #1 e'''^1_2 g'''^2_1 ais'''^1_2 cis''''^2_3 \bar "|"
    e''''^3_4 cis''''^2_3 ais'''^1_2 g'''^2_1 e'''^1_4 \ottava #0 cis'''^4 ais''_4 g''^1 e''^0 cis'' ais' g' \bar "||"
    \break

    % 10.14
    \clef treble \key f \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of F"
    e'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } g' bes' c'' e''^1 g''_1 bes'' c''' \ottava #1 e'''^1 g'''_1 bes'''^1_2 c''''_3 \bar "|"
    e''''^3_4 c''''^2_3 bes''' g'''^3_1 e'''_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } \ottava #0 c'''^4 bes'' g'' e''^0 c'' bes' g' \bar "||"
    \break

    % 11.11
    \clef treble \key f \major
    \textMark \markup \italic "1.  F   ·   Added second"
    f'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } g' a' c'' f''^1 g'' a''_1 c''' \ottava #1 f'''^1 g''' a'''^1_1 c''''^2_3 \bar "|"
    f''''^3_4 c'''' a''' g'''^2_3 f''' \ottava #0 c'''^4 a'' g''_2 f'' c'' a' g' \bar "||"
    \break

    % 11.12
    \clef treble \key f \major
    \textMark \markup \italic "2.  F   ·   Dominant seventh"
    f'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } a' c'' ees'' f''^1 a''_1 c''' ees'''^\markup \fontsize #-3 \bold "(2)" \ottava #1 f'''^1 a'''_1 c''''^1_2 ees''''^2_3 \bar "|"
    f''''^3_4 ees'''' c''''^1_2 a'''^\markup \fontsize #-3 \bold \center-column { "E" "3" }_1 f'''_4 \ottava #0 ees'''^3 c''' a''^2 f'' ees'' c'' a' \bar "||"
    \break

    % 11.13
    \clef treble \key f \major
    \textMark \markup \italic "3.  F   ·   Diminished seventh"
    f'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } aes' b' d'' f''^1 aes''_1 b''_3 d'''_4 \ottava #1 f'''^1_2 aes'''^2_1 b'''^1_2 d''''^2_3 \bar "|"
    f''''^3_4 d''''^2_3 b'''^1_2 aes'''^2_1 f'''^1_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" "E" } \ottava #0 d'''^3 b'' aes'' f'' d''^2 b' aes' \bar "||"
    \break

    % 11.14
    \clef treble \key fis \major
    \textMark \markup \italic "4.  Dominant seventh, first inversion of F♯"
    eis'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } gis' b' cis'' eis''^1 gis''_1 b'' cis''' \ottava #1 eis'''^1 gis'''_1 b'''^1_2 cis''''_3 \bar "|"
    eis''''^3_4 cis''''^2_3 b'''_2 gis'''^3_1 eis'''_4 \ottava #0 cis'''^2 b'' gis'' eis'' cis''^2 b' gis' \bar "||"
    \break

    % 12.11
    \clef treble \key fis \major
    \textMark \markup \italic "1.  F♯   ·   Added second"
    fis'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } gis' ais' cis'' fis''^1 gis'' ais''_1 cis''' \ottava #1 fis'''^1 gis''' ais'''^1_1 cis''''^2_2 \bar "|"
    fis''''^3_3 cis'''' ais''' gis'''^2_3 fis''' \ottava #0 cis'''^\markup \fontsize #-3 \bold \center-column { "E" "4" } ais'' gis''_2 fis'' cis'' ais' gis' \bar "||"
    \break

    % 12.12
    \clef treble \key fis \major
    \textMark \markup \italic "2.  F♯   ·   Dominant seventh"
    fis'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } ais' cis'' e'' fis''^1 ais''_1 cis''' e'''^\markup \fontsize #-3 \bold "(2)" \ottava #1 fis'''^1 ais'''_1 cis''''^1_2 e''''^2_3 \bar "|"
    fis''''^3_4 e'''' cis''''_2 ais'''^3_1 fis'''_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" } \ottava #0 e'''^3 cis''' ais''^2 fis'' e'' cis'' ais' \bar "||"
    \break

    % 12.13
    \clef treble \key fis \major
    \textMark \markup \italic "3.  F♯   ·   Diminished seventh"
    fis'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } a' bis' dis'' fis''^1 a''_1 bis''_3 dis'''_4 \ottava #1 fis'''^1_2 a'''^2_1 bis'''^1_2 dis''''^2_3 \bar "|"
    fis''''^3_4 dis''''^2_3 bis'''^1_2 a'''^2_1 fis'''^1_\markup \fontsize #-3 \bold \center-column { "4" \circle "R" "E" } \ottava #0 dis'''^3 bis'' a'' fis'' dis''^2 bis' a' \bar "||"
    \break

    % 12.14
    \clef treble \key fis \major
    \textMark \markup \italic "4.  F♯   ·   Major seventh"
    fis'4^\markup \fontsize #-3 \bold \center-column { "D" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "G" } ais'^1 cis'' eis'' fis'' ais''^1_1 cis''' eis''' \ottava #1 fis''' ais'''^1_1 cis''''^2 eis''''^3_4 \bar "|"
    fis''''^3_4 eis''''^2_3 cis''''^1 ais'''^3_3 fis''' \ottava #0 eis''' cis''' ais''^3_2 fis'' eis'' cis'' ais'^2 \bar "|"
    \once \override NoteHead.duration-log = #0 fis'1 \bar "|."
  }
}
