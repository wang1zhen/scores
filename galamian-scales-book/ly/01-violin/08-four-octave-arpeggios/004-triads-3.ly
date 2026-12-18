\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef treble \key bes \major
    bes4^1 d'!_1 f' bes'^1 d''!_1 f'' bes''^1 d'''!_1 f''' \ottava #1 bes'''^1 d''''!^2_1 f''''^3_2 \bar "|"
    bes''''^4_3 f'''' d'''' bes'''_3 \strLone "E" \ottava #0 f''' \strBelowEnd^4_1 d''' bes'' f''_4 d'' bes' f'^1 d'_0 \bar "||"
    \break

    \clef treble \key bes \major
    bes4^1_1 d'^4_1 fis'^2_4 \strAbove "D" bes'^1_2 \strLone "D" d'' \strBelowEnd^4_1 \strAboveEnd fis''^2_4 \strAbove "A" bes''^1_2 \strLone "A" d''' \strBelowEnd^4_1 \strAboveEnd fis'''^\markup \fontsize #-3 \bold \center-column { "E" "2" } \ottava #1 bes'''^1_2 \strLone "E" d'''' \strBelowEnd^2_1 fis''''^3_2 \bar "|"
    bes''''^4_3 fis'''' d'''' bes'''_2 \ottava #0 fis'''^2_3 \strLone "A" d''' \strBelowEnd^4 \strAbove "A" bes''^1_2 fis''^2_4 \strAboveEnd \strLone "D" d'' \strBelowEnd^4_1 \strAbove "D" bes'^1_2 fis'^2_4 \strAboveEnd d'^4_1 \bar "||"
    \break

    \clef treble \key bes \major
    bes4^1 ees'_1 g' bes'^1 ees'' g'' bes''^1_2 ees''' g''' \ottava #1 bes'''^1_1 ees''''^2_2 g''''^3_3 \bar "|"
    bes''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "4" }_\markup \fontsize #-3 \bold \center-column { "4" \groupFinger "(3" } g''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" }_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } ees'''' bes''' \ottava #0 g'''^4_3 ees''' bes''^\markup \fontsize #-3 \bold \center-column { "E" "3" } g''_2 ees'' bes' g' ees' \bar "||"
    \break

    \clef treble \key b \major
    ais4^1 cis'_1 e' ais'^1 cis''_1 e'' ais''^1 cis'''_1 e''' \ottava #1 ais'''^1 cis''''^2_1 e''''^3_2 \bar "|"
    ais''''^4_3 e'''' cis'''' ais'''_2 \ottava #0 e'''^4 cis''' ais''_2 e'' cis'' ais'_2 e'^1 cis' \bar "||"
    \break

    \clef treble \key b \major
    b4^1_2 dis'_1 \strLone "G" fis' \strBelowEnd b'^1 dis''_1 fis'' b''^1 dis'''_1 fis''' \ottava #1 b'''^1 dis''''^2_1 fis''''^3_2 \bar "|"
    b''''^\markup \fontsize #-3 \bold \center-column { \pstack "0" "3" "4" }_\markup \fontsize #-3 \bold \center-column { "3" "(0)" } fis''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } dis'''' b'''_2 \ottava #0 fis'''^4 dis''' b''_2 fis'' dis'' b'_2 fis'^1 dis' \bar "|"
    \wholeNote b1 \bar "||"
  }
}
