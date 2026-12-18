\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p69 line 7
    \clef treble \key c \major a'4^2_1\sa "D"\sb "D" b' cis'' dis'' f''^2_1\sb "A" g'' a''
    b''\sa "E" cis'''\sb "E" \bar "|" \newMeasure dis''' f'''^1_3 g'''_1 \ottava #1 a'''^1 b'''_1
    cis'''' dis''''^1_1 f'''' g'''' \bar "|"
    \newMeasure
    \break

    % p69 line 8
    \clef treble \key c \major \ottava #1 a''''4 g'''' f'''' ees'''' des''''^3_2 b'''^2_1 \ottava #0
    a'''_3 g'''^2 f''' \bar "|" \newMeasure ees'''^3_2 des''' b''^1_4\sb "A" a''^4\sa "A" g'' f''
    ees''^1\sb "D" des'' b'^3_2 \bar "|" \newMeasure \wholeNote a'1 \bar "||"
    \newMeasure
    \break
  }
}
