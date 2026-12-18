\version "2.24.4"
\include "ly/shared/ch08-vn-va.ily"

\score {
  \new Staff \absolute {
    \chEightSetup

    \textMark \markup \column { \bold "Key of C" "C Minor" }
    \clef alto \key c \major
    c4 ees^2_1 g^0_3 c'^1 ees'_1 g' c''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } ees''_1 \clef treble g'' c'''^1 ees'''^2_1 g'''^3_2 \bar "|"
    c''''^4_3 g''' ees''' c'''_\markup \fontsize #-3 \bold \center-column { "2" \groupFinger "(4" } g''^4 ees'' \clef alto c''_\markup \fontsize #-3 \bold \center-column { "2" "1" } g'_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } ees' c'_2 g^0 ees \bar "||"
    \break

    \textMark \markup \column { "C Major" }
    \clef alto \key c \major
    c4 e!_1 g^0_3 c'^1 e'!_1 g' c''^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } e''!_1 \clef treble g'' c'''^1 e'''!^2_1 g'''^3_2 \bar "|"
    c''''^4_3 g''' e''' c'''_\markup \fontsize #-3 \bold \center-column { "2" \groupFinger "(4" } g''^4 e'' \clef alto c''_\markup \fontsize #-3 \bold \center-column { "2" "1" } g'_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "3)" } e' c'_2 g^0 e \bar "||"
    \break

    \textMark \markup \column { "Augmented" }
    \clef alto \key c \major
    c4 e^3_1 gis^1_4 c'^1_2 \strBelow "G" e'^4_1 gis'^\markup \fontsize #-3 \bold \center-column { "D" "2" }_4 \strBelowEnd c''^1_2 \strBelow "D" e''^3_1 \clef treble gis''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } \strBelowEnd c'''^1 \strLone "A" e''' \strBelowEnd^2_1 gis'''^3_2 \bar "|"
    c''''^4_3 gis''' e''' c'''_2 gis''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_\markup \fontsize #-3 \bold \center-column { "4" "(3)" } \strBelow "D" e''_1 \clef alto c''_2 \strBelowEnd gis'_4 \strBelow "G" e'_1 \strAbove "G" c'^4_2 \strBelowEnd gis_4 \strAboveEnd e_1 \bar "||"
    \break

    \textMark \markup \column { "Subdominant six-four" }
    \clef alto \key c \major
    c4 f^1_1 a c' f'_1 a' c''^1 f''_1 \strLone "D" \clef treble a'' \strBelowEnd c'''^1 f'''^2_1 a'''^3_2 \bar "|"
    c''''^4_3 a''' f''' c'''_4 a''^4_3 f'' \clef alto c'' a'_2 f'^2 c' a f \bar "||"
    \break

    \textMark \markup \column { "Diminished (Seventh) of D♭*" }
    \clef alto \key des \major
    c4^0 ees_2 ges_4 \parenthesize a_1 c'^1_3 ees'_1 ges'_2 \parenthesize a'_0 c''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_2 ees''_4 \clef treble ges''^\markup \fontsize #-3 \bold "A"_1 \parenthesize a''_2 c'''^1_3 ees'''^2_1 ges'''^3_2 \parenthesize a'''_3 \bar "|"
    c''''^4_4 \parenthesize a'''_3 ges'''_2 ees'''_1 c'''_3 \parenthesize a''_2 ges''^3_1 ees''_4 \clef alto c''_2 \parenthesize a'_0 ges'_2 ees'_1 c'^2_3 \parenthesize a_1 ges_4 ees_2 \bar "||"
    \break

    \textMark \markup \column { \bold "Key of D♭" "D♭ Minor" }
    \clef alto \key des \major
    des4^1 fes_1 aes des'^1 fes'_1 aes' des''^1 fes''_1 \clef treble aes'' des'''^1 fes'''^2_1 aes'''^3_2 \bar "|"
    des''''^4_3 aes''' fes''' des'''^1_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } aes''^4 fes'' des''_2 \clef alto aes'_\markup \fontsize #-3 \bold "(4)" fes' des'_2 aes^1 fes \bar "||"
    \break

    \textMark \markup \column { "D♭ Major" }
    \clef alto \key des \major
    des4 f!_1 aes des'^1 f'!_1 aes' des''^1 \clef treble f''!_1 aes'' des'''^1 f'''!^2_1 aes'''^3_2 \bar "|"
    des''''^4_3 aes''' f''' des'''_2 aes''^4 f''^2 des''_2 \clef alto aes' f' des'_2 aes^1 f \bar "||"
  }
}
