\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p69 line 3
    \clef treble \key c \major dis'4^2_1\sb "D" f'^3 g' a'^1_0 b'_2 cis'' dis''^1_1\sa "A" f''^2_2
    g'' \bar "|" \newMeasure a'' b''_2\sa "E"\sb "E" cis''' dis'''^1_1 f'''^2 \ottava #1 g'''
    a'''^1_1 b''' cis'''' \bar "|"
    \newMeasure
    \break

    % p69 line 4
    \clef treble \key c \major \ottava #1 dis''''4 cis'''' b''' a''' g'''^3_3 \ottava #0 f''' ees'''
    des'''^2_4\sb "A" b''^1_3 \bar "|" \newMeasure a''^4\sa "A" g''_3 f'' ees''
    des''^3_4\sa "D"\sb "D" b'^2 a' g'\su "(2)" "4"_3 f' \bar "||"
    \newMeasure
    \break
  }
}
