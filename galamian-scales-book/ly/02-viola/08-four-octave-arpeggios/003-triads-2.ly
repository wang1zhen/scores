\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \textMark \markup \column { "Augmented" }
    \clef alto \key des \major
    des4 f^4_1 a^2_4 des'^1_2 \strBelow "G" f'^4_1 a'^2_4 \strBelowEnd des''^1_2 \strBelow "D" \clef treble f''^4_1 a''^2 \strBelowEnd des'''^1_2 f'''^2_1 a'''^3_2 \bar "|"
    des''''^4_3 a''' f''' des'''_2 a''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_3 \strLone "D" f'' \strBelowEnd^4 \strAbove "D" \clef alto des''^1_2 a'^2_4 \strAboveEnd \strLone "G" f' \strBelowEnd^4_1 \strAbove "G" des'^1_2 a^2_4 \strAboveEnd f^4_1 \bar "||"
    \break

    \textMark \markup \column { "Subdominant six-four" }
    \clef alto \key des \major
    des4 ges_1 bes des'^1 ges'_1 bes' des''^1 \clef treble ges''_1 bes'' des'''^1 ges'''^2_1 bes'''^3_2 \bar "|"
    des''''^4_3 bes''' ges''' des'''_4 bes''^4 ges'' des'' \clef alto bes'_2 ges'^\markup \fontsize #-3 \bold \center-column { "D" "3" } des' bes ges \bar "||"
    \break

    \textMark \markup \column { "Diminished (Seventh) of D" }
    \clef alto \key d \major
    cis4^1 e^2 g^0 \parenthesize ais_2 cis'^1_4 e'_1 g'_1 \parenthesize ais' cis''^1_4 e'' \clef treble g''_4 \parenthesize ais''_1 cis'''^1_3 e'''^2_1 g'''^3_2 \parenthesize ais'''_3 \bar "|"
    cis''''^4_4 \parenthesize ais'''_3 g'''_2 e'''_1 cis'''_3 \parenthesize ais''_1 g''^4_4 \clef alto e'' cis''_4 \parenthesize ais'_3 g'_1 e'_4 \strLone "G" cis' \strBelowEnd_2 \parenthesize ais_1 g^0 e \bar "||"
    \break

    \textMark \markup \column { \bold "Key of D" "D Minor" }
    \clef alto \key d \major
    d4 f_1 a d'^1 f'_1 a' d''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } f''_1 \clef treble a'' d'''^1 f'''^2_1 a'''^3_2 \bar "|"
    d''''^4_3 a''' f''' d'''_2 a''^4 f''^2 d''^1_2 \clef alto a'^0 f' d'_2 a f \bar "||"
    \break

    \textMark \markup \column { "D Major" }
    \clef alto \key d \major
    d4 fis!_1 a d'^1 fis'!_1 a' d''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } fis''!_1 \clef treble a'' d'''^1 fis'''!^2_1 a'''^3_2 \bar "|"
    d''''^4_3 a''' fis''' d'''_2 a''^4 fis''^3 d''_2 \clef alto a'^0 fis' d'_2 a fis \bar "||"
    \break

    \textMark \markup \column { "Augmented" }
    \clef alto \key d \major
    d4 fis^4_1 ais^2_4 \strLone "G" d' \strBelowEnd^1_2 fis'^4_1 ais'^2_4 d''^1 \clef treble fis''^4_1 ais''^2 d'''^1_2 fis'''^2_1 ais'''^3_2 \bar "|"
    d''''^4_3 ais''' fis''' d'''_2 ais''^2_3 \strLone "D" fis'' \strBelowEnd^4 \strAbove "D" \clef alto d''^1_2 ais'^2_4 \strAboveEnd \strLone "G" fis' \strBelowEnd^4_1 \strAbove "G" d'^1_2 ais^2_4 \strAboveEnd fis^4_1 \bar "||"
    \break

    \textMark \markup \column { "Subdominant six-four" }
    \clef alto \key d \major
    d4 g_1 b d'^1 g'_1 b' d''^1 \clef treble g''_1 b'' d'''^1 g'''^2_1 b'''^3_2 \bar "|"
    d''''^4_3 b''' g''' d'''_4 b''^4_3 g'' \clef alto d'' b'_3 g'^3 d'^0_0 b g \bar "||"
    \break

    \textMark \markup \column { "Diminished (Seventh) of E♭" }
    \clef alto \key ees \major
    d4 f aes \parenthesize b d'^\markup \fontsize #-3 \bold \center-column { "D" "1" }_0 f' aes'_4 \parenthesize b'_1 \strLone "A" d'' \strBelowEnd^1_3 \clef treble f'' aes''_2 \parenthesize b''_3 d'''^1_4 f'''^2_1 aes'''^3_2 \parenthesize b'''_3 \bar "|"
    d''''^4_4 \parenthesize b'''_3 aes'''_2 f'''_1 d'''_4 \parenthesize b''_3 aes''^4_2 \clef alto f''_1 d''_3 \parenthesize b' aes' f' d' \parenthesize b aes^1 f \bar "||"
    \break

    \textMark \markup \column { \bold "Key of E♭" "E♭ Minor" }
    \clef alto \key ees \major
    ees4^1 ges_1 bes ees'^1 ges'_1 bes' ees''^1 \clef treble ges''_1 bes'' ees'''^1 ges'''^2_1 bes'''^3_2 \bar "|"
    ees''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "4" }_3 bes'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } ges''' ees'''_3 \strLone "A" bes'' \strBelowEnd^4_1 ges''_3 \strLone "D" \clef alto ees'' \strBelowEnd bes'_4 ges' ees' bes^1 ges \bar "||"
  }
}
