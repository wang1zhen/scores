\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \clef alto \key f \major
    c4 ees_2 fis^4_4 a c'^1 ees' fis' a'_0 \bar "|"
    \clef treble c''^1_1 ees'' fis''_1 a''_2 c'''^1_3 ees'''^2_1 fis'''^1_2 a'''^2_3 \bar "|"
    c''''^3_4 a'''_3 fis'''_2 ees'''^2_1 c'''^1_4 a''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_3 fis'' ees''_4 \bar "|"
    \clef alto c'' a'^\markup \fontsize #-3 \bold \center-column { "(0)" "D" "4" }_0 fis' ees' c' a fis^4 ees^2 \bar "||"
    \break

    \clef alto \key des \major
    c4 ees^2_2 ges aes c'^1 ees' ges'_1 aes' \bar "|"
    \clef treble c''^1 ees'' ges''_1 aes'' c'''^1 ees'''^2_1 ges'''^1_2 aes'''_3 \bar "|"
    c''''^3_4 aes'''^2 ges''' ees'''^2 c'''^1_4 aes''^4 ges'' ees''_4 \bar "|"
    \clef alto c'' aes' ges'^3 ees' c' aes ges ees \bar "||"
    \break

    \clef alto \key des \major
    des4 ees f aes des'^1 ees' f' aes'_1 \bar "|"
    \clef treble des''^1 ees'' f'' aes'' des'''^1_1 ees''' f'''^1_1 aes'''^2_2 \bar "|"
    des''''^3_3 aes''' f''' ees'''^2_2 des''' aes''^4_4 f'' ees'' \bar "|"
    \clef alto des'' aes' f'_2 ees' des' aes^1 f ees \bar "||"
    \break

    \clef alto \key des \major
    des4 f aes ces'_1 des'^1 f' aes' ces''_1 \bar "|"
    \clef treble des''^1 f'' aes'' ces'''_1 des'''^1 f'''^2_1 aes'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" }_2 ces''''^\markup \fontsize #-3 \bold \center-column { "4" "2" }_3 \bar "|"
    des''''^\markup \fontsize #-3 \bold \center-column { "4" "3" }_3 ces''''^\markup \fontsize #-3 \bold \center-column { "4" \transparent "1" }_3 aes'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" }_2 f'''^2_1 des'''^1_2 ces'''^4 aes''^3_3 f'' \bar "|"
    \clef alto des''^\markup \fontsize #-3 \bold \center-column { "A" "3" } ces'' aes'_4 f' des' ces' aes f \bar "||"
    \break

    \clef alto \key f \major
    cis4^1_1 e^3 g^0_0 bes cis'^1_4 e' g'^4_1 bes'^2 \bar "|"
    \clef treble cis''^1 e'' \strLone "A" g'' \strBelowEnd^4_1 bes''^2_2 cis'''^1_3 e'''^2_1 g'''^1_2 bes'''^2_3 \bar "|"
    cis''''^3_4 bes'''_3 g'''_2 e'''^2_1 cis'''^1_4 bes''^4_3 g''^3 e''_4 \strLone "A" \bar "|"
    \clef alto cis'' \strBelowEnd^4 bes'^2 g'^3 e' cis'^4 bes g e \bar "||"
    \break

    \clef alto \key d \major
    cis4^1_1 e^2_2 g a cis'^1 e' g'_1 a' \bar "|"
    \clef treble cis''^1 e'' g''_1 a'' cis'''^1 e'''^2_1 g'''^3_2 a'''^4_3 \bar "|"
    cis''''^\markup \fontsize #-3 \bold \center-column { "0" "4" }_4 a'''^4_3 g''' e'''^2_1 cis'''^1_4 a''^4 g'' e''_4 \bar "|"
    \clef alto cis'' a' g'^3 e' cis' a g e \bar "||"
    \break

    \clef alto \key d \major
    d4 e fis a d'^1_0 e' fis' a'_1 \bar "|"
    \clef treble d''^1 e'' fis'' a''_4 d'''^1_1 e''' fis'''^1_1 a'''^2_2 \bar "|"
    d''''^3_3 a''' fis''' e'''^2_2 d''' a''^4_4 fis''^3_2 e'' \bar "|"
    \clef alto d''_3 a'^0 fis' e' d' a fis e \bar "||"
    \break

    \clef alto \key d \major
    d4 fis a c' d'^1_0 fis'_1 a' c''^\markup \fontsize #-3 \bold "(2)"_1 \strLone "D" \bar "|"
    \clef treble d'' \strBelowEnd^1 fis'' a'' c'''^2_1 d'''^1 fis'''^2_1 a'''^3_2 c''''^4_3 \bar "|"
    d''''^4_3 c''''^4_3 a'''_2 fis'''_1 d'''_2 c'''^4 a''^3_3 fis'' \bar "|"
    \clef alto d''_3 c'' a'^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } fis' d' c' a fis \bar "||"
  }
}
