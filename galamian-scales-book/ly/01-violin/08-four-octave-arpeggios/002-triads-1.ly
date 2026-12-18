\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef treble \key c \major
    g4 bes^2_1 d'^0_3 g'^1 bes'_1 d'' g''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } bes''_1 d''' \ottava #1 g'''^1 bes'''^2_1 d''''^3_2 \bar "|"
    g''''^4_3 d'''' bes''' g'''_\markup \fontsize #-3 \bold \center-column { "2" \groupFinger "(4" } \ottava #0 d'''^4 bes'' g''_\markup \fontsize #-3 \bold \center-column { "2" "1" } d''_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } bes' g'_2 d'^0 bes \bar "||"
    \break

    \clef treble \key c \major
    g4 b!_1 d'^0_3 g'^1 b'!_1 d'' g''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } b''!_1 d''' \ottava #1 g'''^1 b'''!^2_1 d''''^3_2 \bar "|"
    g''''^4_3 d'''' b''' g'''_\markup \fontsize #-3 \bold \center-column { "2" \groupFinger "(4" } \ottava #0 d'''^4 b'' g''_\markup \fontsize #-3 \bold \center-column { "2" "1" } d''_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } b' g'_2 d'^0 b \bar "||"
    \break

    \clef treble \key c \major
    g4 b^3_1 dis'^1_4 g'^1_2 \strBelow "D" b'^4_1 dis''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_4 \strBelowEnd g''^1_2 \strBelow "A" b''^3_1 dis'''^\markup \fontsize #-3 \bold \center-column { "E" "2" }_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } \strBelowEnd \ottava #1 g'''^1 \strLone "E" b''' \strBelowEnd^2_1 dis''''^3_2 \bar "|"
    g''''^4_3 dis'''' b''' g'''_2 \ottava #0 dis'''^\markup \fontsize #-3 \bold \center-column { "E" "4" }_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } \strBelow "A" b''_1 g''_2 \strBelowEnd dis''_4 \strBelow "D" b' \strAbove "D"_1 g'^4_2 \strBelowEnd dis'_4 \strAboveEnd b_1 \bar "||"
    \break

    \clef treble \key c \major
    g4 c'^1_1 e' g' c''_1 e'' g''^1 c'''_1 e''' \ottava #1 g'''^1 c''''^2_1 e''''^3_2 \bar "|"
    g''''^4_3 e'''' c'''' g'''_4 \ottava #0 e'''^4_3 c''' g'' e''_2 c''^2 g' e' c' \bar "||"
    \break

    \clef treble \key aes \major
    g4 bes^1_1 des' g' bes'_1 des'' g''^\markup \fontsize #-3 \bold \center-column { "A" "1" } bes''_1 des'''^\markup \fontsize #-3 \bold \center-column { "E" "1" } \ottava #1 g'''^1 bes'''^2_1 des''''^3_2 \bar "|"
    g''''^4_3 des'''' bes''' g'''_2 \ottava #0 des'''^3 bes'' g''_2 des'' bes' g'^2_2 des' bes \bar "||"
    \break

    \clef treble \key aes \major
    aes4^1 ces'_1 ees' aes'^1 ces''_1 ees'' aes''^1 ces'''_1 ees''' \ottava #1 aes'''^1 ces''''^2_1 ees''''^3_2 \bar "|"
    aes''''^4_3 ees'''' ces'''' aes'''_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } \ottava #0 ees'''^4 ces''' aes''_2 ees''_\markup \fontsize #-3 \bold "(4)" ces'' aes'_2 ees'^1 ces' \bar "||"
    \break

    \clef treble \key aes \major
    aes4 c'!_1 ees' aes'^1 c''!_1 ees'' aes''^1 c'''!_1 ees''' \ottava #1 aes'''^1 c''''!^2_1 ees''''^3_2 \bar "|"
    aes''''^4_3 ees'''' c'''' aes'''_2 \ottava #0 ees'''^4 c'''^2 aes''_2 ees'' c'' aes'_2 ees'^1 c' \bar "||"
  }
}
