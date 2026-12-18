\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef treble \key c \major
    g4 bes_2 cis'^4_4 e' g'^1 bes' cis'' e''_0 \bar "|"
    g''^1_1 bes'' cis'''_1 e'''_2 \ottava #1 g'''^1_3 bes'''^2_1 cis''''^1_2 e''''^2_3 \bar "|"
    g''''^3_4 e''''_3 cis''''_2 bes'''^2_1 \ottava #0 g'''^1_4 e'''^\markup \fontsize #-3 \bold \center-column { "E" "3" }_3 cis''' bes''_4 \bar "|"
    g'' e''^\markup \fontsize #-3 \bold \center-column { "(0)" "A" "4" }_0 cis'' bes' g' e' cis'^4 bes^2 \bar "||"
    \break

    \clef treble \key aes \major
    g4 bes^2_2 des' ees' g'^1 bes' des''_1 ees'' \bar "|"
    g''^1 bes'' des'''_1 ees''' \ottava #1 g'''^1 bes'''^2_1 des''''^1_2 ees''''_3 \bar "|"
    g''''^3_4 ees''''^2 des'''' bes'''^2 \ottava #0 g'''^1_4 ees'''^4 des''' bes''_4 \bar "|"
    g'' ees'' des''^3 bes' g' ees' des' bes \bar "||"
    \break

    \clef treble \key aes \major
    aes4 bes c' ees' aes'^1 bes' c'' ees''_1 \bar "|"
    aes''^1 bes'' c''' ees''' \ottava #1 aes'''^1_1 bes''' c''''^1_1 ees''''^2_2 \bar "|"
    aes''''^3_3 ees'''' c'''' bes'''^2_2 \ottava #0 aes''' ees'''^4_4 c''' bes'' \bar "|"
    aes'' ees'' c''_2 bes' aes' ees'^1 c' bes \bar "||"
    \break

    \clef treble \key aes \major
    aes4 c' ees' ges'_1 aes'^1 c'' ees'' ges''_1 \bar "|"
    aes''^1 c''' ees''' ges'''_1 \ottava #1 aes'''^1 c''''^2_1 ees''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" }_2 ges''''^\markup \fontsize #-3 \bold \center-column { "4" "2" }_3 \bar "|"
    aes''''^\markup \fontsize #-3 \bold \center-column { "4" "3" }_3 ges''''^\markup \fontsize #-3 \bold \center-column { "4" \transparent "1" }_3 ees''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" }_2 c''''^2_1 \ottava #0 aes'''^1_2 ges'''^4 ees'''^3_3 c''' \bar "|"
    aes''^\markup \fontsize #-3 \bold \center-column { "E" "3" } ges'' ees''_4 c'' aes' ges' ees' c' \bar "||"
    \break

    \clef treble \key c \major
    gis4^1_1 b^3 d'^0_0 f' gis'^1_4 b' d''^4_1 f''^2 \bar "|"
    gis''^1 b'' \strLone "E" d''' \strBelowEnd^4_1 f'''^2_2 \ottava #1 gis'''^1_3 b'''^2_1 d''''^1_2 f''''^2_3 \bar "|"
    gis''''^3_4 f''''_3 d''''_2 b'''^2_1 \ottava #0 gis'''^1_4 f'''^\markup \fontsize #-3 \bold \center-column { "E" "4" }_3 d'''^3 b''_4 \strLone "E" \bar "|"
    gis'' \strBelowEnd^4 f''^2 d''^3 b' gis'^4 f' d' b \bar "||"
    \break

    \clef treble \key a \major
    gis4^1 b^2_2 d' e' gis'^1 b' d''_1 e'' \bar "|"
    gis''^1 b'' d'''_1 e''' \ottava #1 gis'''^1 b'''^2_1 d''''^3_2 e''''^4_3 \bar "|"
    gis''''^\markup \fontsize #-3 \bold \center-column { "0" "4" }_4 e''''^4_3 d'''' b'''^2_1 \ottava #0 gis'''^1_4 e'''^4 d''' b''_4 \bar "|"
    gis'' e'' d''^3 b' gis' e' d' b \bar "||"
    \break

    \clef treble \key a \major
    a4 b cis' e' a'^1_0 b' cis'' e''_1 \bar "|"
    a''^1 b'' cis''' e'''_4 \ottava #1 a'''^1_1 b''' cis''''^1_1 e''''^2_2 \bar "|"
    a''''^3_3 e'''' cis'''' b'''^2_2 \ottava #0 a''' e'''^4_4 cis'''^3_2 b'' \bar "|"
    a''_3 e''^0 cis'' b' a' e' cis' b \bar "||"
    \break

    \clef treble \key a \major
    a4 cis' e' g' a'^1_0 cis''_1 e'' g''^\markup \fontsize #-3 \bold "(2)"_1 \strLone "A" \bar "|"
    a'' \strBelowEnd^1 cis''' e''' g'''^2_1 \ottava #1 a'''^1 cis''''^2_1 e''''^3_2 g''''^4_3 \bar "|"
    a''''^4_3 g''''^4_3 e''''_2 cis''''_1 \ottava #0 a'''_2 g'''^4 e'''^3_3 cis''' \bar "|"
    a''_3 g'' e''^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } cis'' a' g' e' cis' \bar "||"
    \break

    \clef treble \key a \major
    a4^2_1 c'^4 dis'^1 fis' a'^1_0 c'' dis''^4_1 fis'' \bar "|"
    a''^1_4 c'''_2 dis'''^4_1 fis'''^2_2 \ottava #1 a'''^1_3 c''''^2_1 dis''''^1_2 fis''''^2_3 \bar "|"
    a''''^3_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } fis''''_3 dis''''_2 c''''^2_1 \ottava #0 a'''^1_4 fis'''^\markup \fontsize #-3 \bold \center-column { "E" "3" }_3 dis''' c'''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_4 \bar "|"
    a'' fis''^3 dis'' c'' a'_0 fis'^3 dis' c'^4 \bar "||"
  }
}
