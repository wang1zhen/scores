\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \textMark \markup \column { "E♭ Major" }
    \clef alto \key ees \major
    ees4^1 g!_1 bes ees'^\markup \fontsize #-3 \bold \center-column { "D" "1" } g'!_1 bes' ees''^1 \clef treble g''!_1 bes'' ees'''^1 g'''!^2_1 bes'''^3_2 \bar "|"
    ees''''^4_3 bes''' g''' ees'''_3 \strLone "A" bes'' \strBelowEnd^4_1 g'' \clef alto ees'' bes'_4 g' ees' bes^1 g_0 \bar "||"
    \break

    \textMark \markup \column { "Augmented" }
    \clef alto \key ees \major
    ees4^1_1 g^4_1 b^2_4 \strAbove "G" ees'^1_2 \strLone "G" g' \strBelowEnd^4_1 \strAboveEnd b'^2_4 \strAbove "D" ees''^1_2 \strLone "D" \clef treble g'' \strBelowEnd_1 \strAboveEnd b''^\markup \fontsize #-3 \bold \center-column { "A" "2" } ees'''^1_2 \strLone "A" g''' \strBelowEnd^2_1 b'''^3_2 \bar "|"
    ees''''^4_3 b''' g''' ees'''_2 b''^2_3 \strLone "D" g'' \strBelowEnd^4 \strAbove "D" \clef alto ees''^1_2 b'^2_4 \strAboveEnd \strLone "G" g' \strBelowEnd^4_1 \strAbove "G" ees'^1_2 b^2_4 \strAboveEnd g^4_1 \bar "||"
    \break

    \textMark \markup \column { "Subdominant six-four" }
    \clef alto \key ees \major
    ees4^1_1 aes_1 c' ees'^1 aes' c'' ees''^1_2 \clef treble aes'' c''' ees'''^1_1 aes'''^2_2 c''''^3_3 \bar "|"
    ees''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "4" }_\markup \fontsize #-3 \bold \center-column { "4" \groupFinger "(3" } c''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" }_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } aes''' ees''' c'''^4_3 aes'' \clef alto ees''^\markup \fontsize #-3 \bold \center-column { "A" "3" } c''_2 aes' ees' c' aes \bar "||"
    \break

    \textMark \markup \column { "Diminished (Seventh) of E" }
    \clef alto \key e \major
    dis4^1_2 fis_4 a_1 \parenthesize bis_3 dis'^1_1 fis'_1 a'_3 \parenthesize bis'_4 dis''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 \strLone "A" \clef treble fis'' \strBelowEnd_1 a''_2 \parenthesize bis''_3 dis'''^1_4 fis'''^2_1 a'''^3_2 \parenthesize bis'''_3 \bar "|"
    dis''''^4_4 \parenthesize bis'''_3 a'''_2 fis'''_1 dis'''^1_4 \parenthesize bis''_3 a''^4_2 fis''_1 \clef alto dis''_2 \parenthesize bis'_4 a'_3 fis'_1 dis'_1 \parenthesize bis_3 a^1 fis \bar "||"
    \break

    \textMark \markup \column { \bold "Key of E" "E Major" }
    \clef alto \key e \major
    e4^1_2 gis_1 \strLone "G" b \strBelowEnd e'^1 gis'_1 b' e''^1 \clef treble gis''_1 b'' e'''^1 gis'''^2_1 b'''^3_2 \bar "|"
    e''''^\markup \fontsize #-3 \bold \center-column { \pstack "0" "3" "4" }_\markup \fontsize #-3 \bold \center-column { "3" "(0)" } b'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } gis''' e'''_2 b''^4 gis'' \clef alto e''_2 b' gis' e'_2 b^1 gis \bar "|"
    \wholeNote e1 \bar "||"
  }
}
