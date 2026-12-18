\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef treble \key bes \major
    a4^1 c' ees' f' a'^1_0 c''_1 ees'' f''_1 \bar "|"
    a''^1 c''' ees''' f'''_1 \ottava #1 a'''^1 c''''^2_1 ees''''^1_2 f'''' \bar "|"
    a''''^3_4 f''''^2 ees'''' c''''^2 \ottava #0 a'''^1_4 f'''^4 ees''' c''' \bar "|"
    a''^\markup \fontsize #-3 \bold \center-column { "E" "3" } f''_4 ees'' c'' a'_0 f' ees' c' \bar "||"
    \break

    \clef treble \key bes \major
    bes4^1_1 c' d' f' bes'^1 c'' d'' f''_1 \bar "|"
    bes''^1 c''' d''' f'''_1 \ottava #1 bes'''^1_3 c''''_1 d''''^1 f''''^2_3 \bar "|"
    bes''''^3_4 f'''' d'''' c''''^2 \ottava #0 bes'''_3 f'''^4_1 d''' c''' \bar "|"
    bes'' f''_4 d''^2 c'' bes' f' d' c' \bar "||"
    \break

    \clef treble \key bes \major
    bes4^1_1 d' f' aes' bes'^1 d'' f''_1 aes''^2 \bar "|"
    bes''^1 d''' f'''_1 \ottava #1 aes'''^2_2 bes'''^1 d''''^2_1 f''''^3_2 aes''''^4_3 \bar "|"
    bes''''^4_3 aes''''^4_3 f''''^3_2 d''''^2_1 bes'''^1_3 \strLone "E" aes''' \strBelowEnd^\markup \fontsize #-3 \bold \center-column { "E" "4" } \ottava #0 f'''^3_1 d'''_3 \bar "|"
    bes''^3 aes'' f'' d'' bes' aes' f' d' \bar "||"
    \break

    \clef treble \key bes \major
    bes4^1_2 cis'^3_4 e'^4_1 g' bes'^\markup \fontsize #-3 \bold \center-column { "D" "1" } cis''^3 e''^4_1 g'' \bar "|"
    bes''^1_4 cis'''^3_2 e'''^4_1 g'''^2_2 \ottava #1 bes'''^1_3 cis''''^2_1 e''''^1_2 g''''^2_3 \bar "|"
    bes''''^3_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } g''''^2_3 e''''^1_2 cis''''^2_1 bes'''^1_4 \ottava #0 g'''^4_3 e'''^3_1 cis'''_4 \strLone "E" \bar "|"
    bes'' \strBelowEnd^\markup \fontsize #-3 \bold \center-column { "E" "3" }_3 g'' e''_0 cis''_2 bes' g' e' cis' \bar "||"
    \break

    \clef treble \key b \major
    ais4^1 cis'_1 e' fis' ais'^1 cis'' e'' fis''_1 \bar "|"
    ais''^1 cis''' e'''_\markup \fontsize #-3 \bold "(2)" fis'''_1 \ottava #1 ais'''^1 cis''''^2_1 e''''^1_2 fis'''' \bar "|"
    ais''''^3_4 fis''''^2 e'''' cis''''^2 ais'''^1_4 \ottava #0 fis'''^4 e''' cis'''_3 \bar "|"
    ais''^3 fis'' e'' cis'' ais' fis' e' cis' \bar "||"
    \break

    \clef treble \key b \major
    b4^1_1 cis' dis' fis' b'^1 cis'' dis'' fis''_1 \bar "|"
    b''^1 cis''' dis''' fis'''_1 \ottava #1 b'''^1_3 cis''''_1 dis''''^1 fis''''^2_3 \bar "|"
    b''''^3_\markup \fontsize #-3 \bold \center-column { "4" \pstack "3" "0" } fis''''_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } dis'''' cis''''^2 b'''_3 \ottava #0 fis'''^4_1 dis''' cis''' \bar "|"
    b'' fis''_4 dis''^2 cis'' b' fis' dis' cis' \bar "|"
    \wholeNote b1 \bar "||"
  }
}
