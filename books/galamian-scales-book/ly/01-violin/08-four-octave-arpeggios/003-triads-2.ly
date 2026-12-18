\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef treble \key aes \major
    aes4 c'^4_1 e'^2_4 aes'^1_2 \strBelow "D" c''^4_1 e''^2_4 \strBelowEnd aes''^1_2 \strBelow "A" c'''^4_1 e'''^2 \strBelowEnd \ottava #1 aes'''^1_2 c''''^2_1 e''''^3_2 \bar "|"
    aes''''^4_3 e'''' c'''' aes'''_2 \ottava #0 e'''^\markup \fontsize #-3 \bold \center-column { "E" "2" }_3 \strLone "A" c''' \strBelowEnd^4 \strAbove "A" aes''^1_2 e''^2_4 \strAboveEnd \strLone "D" c'' \strBelowEnd^4_1 \strAbove "D" aes'^1_2 e'^2_4 \strAboveEnd c'^4_1 \bar "||"
    \break

    \clef treble \key aes \major
    aes4 des'_1 f' aes'^1 des''_1 f'' aes''^1 des'''_1 f''' \ottava #1 aes'''^1 des''''^2_1 f''''^3_2 \bar "|"
    aes''''^4_3 f'''' des'''' aes'''_4 \ottava #0 f'''^4 des''' aes'' f''_2 des''^\markup \fontsize #-3 \bold \center-column { "A" "3" } aes' f' des' \bar "||"
    \break

    \clef treble \key a \major
    gis4^1 b^2_1 d'^0_3 gis'^1 b'_1 d'' gis''^1 b''_1 d''' \ottava #1 gis'''^1 b'''^2_1 d''''^3_2 \bar "|"
    gis''''^4_3 d'''' b''' gis'''_2 \ottava #0 d'''^4 b'' gis''_2 d'' b' gis'_2 d'^0 b \bar "||"
    \break

    \clef treble \key a \major
    a4 c'_1 e' a'^1 c''_1 e'' a''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } c'''_1 e''' \ottava #1 a'''^1 c''''^2_1 e''''^3_2 \bar "|"
    a''''^4_3 e'''' c'''' a'''_2 \ottava #0 e'''^4 c'''^2 a''^1_2 e''^0 c'' a'_2 e' c' \bar "||"
    \break

    \clef treble \key a \major
    a4 cis'!_1 e' a'^1 cis''!_1 e'' a''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } cis'''!_1 e''' \ottava #1 a'''^1 cis''''!^2_1 e''''^3_2 \bar "|"
    a''''^4_3 e'''' cis'''' a'''_2 \ottava #0 e'''^4 cis'''^3 a''_2 e''^0 cis'' a'_2 e' cis' \bar "||"
    \break

    \clef treble \key a \major
    a4 cis'^4_1 eis'^2_4 a'^1_2 \strLone "D" cis'' \strBelowEnd^4_1 eis''^2_4 a''^1_2 \strLone "A" cis''' \strBelowEnd^4_1 eis'''^2 \ottava #1 a'''^1_2 \strLone "E" cis'''' \strBelowEnd^2_1 eis''''^3_2 \bar "|"
    a''''^4_3 eis'''' cis'''' a'''_2 \ottava #0 eis'''^2_3 \strLone "A" cis''' \strBelowEnd^4 \strAbove "A" a''^1_2 eis''^2_4 \strAboveEnd \strLone "D" cis'' \strBelowEnd^4_1 \strAbove "D" a'^1_2 eis'^2_4 \strAboveEnd cis'^4_1 \bar "||"
    \break

    \clef treble \key a \major
    a4 d'_1 fis' a'^1 d''_1 fis'' a''^1 d'''_1 fis''' \ottava #1 a'''^1 d''''^2_1 fis''''^3_2 \bar "|"
    a''''^4_3 fis'''' d'''' a'''_4 \ottava #0 fis'''^4_3 d''' a'' fis''_3 d''^3 a'^0_0 fis' d' \bar "||"
    \break

    \clef treble \key bes \major
    a4 c'_1 ees' a'^1 c''_1 ees'' a''^1 c'''_1 ees''' \ottava #1 a'''^1 c''''^2_1 ees''''^3_2 \bar "|"
    a''''^4_3 ees'''' c'''' a'''_2 \ottava #0 ees'''^4 c''' a''_2 ees'' c'' a'_2 ees'^1 c' \bar "||"
    \break

    \clef treble \key bes \major
    bes4^1 des'_1 f' bes'^1 des''_1 f'' bes''^1 des'''_1 f''' \ottava #1 bes'''^1 des''''^2_1 f''''^3_2 \bar "|"
    bes''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "4" }_3 f''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } des'''' bes'''_3 \strLone "E" \ottava #0 f''' \strBelowEnd^4_1 des'''_3 \strLone "A" bes'' \strBelowEnd f''_4 des'' bes' f'^1 des' \bar "||"
  }
}
