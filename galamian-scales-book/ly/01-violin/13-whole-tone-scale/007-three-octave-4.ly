\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p69 line 5
    \clef treble \key c \major fis'4^2_1\sa "D"\sb "D" gis' ais'^4_3 c''^1_4\sa "A" d''_1\sb "A" e''
    fis''^1 gis''_1 ais''^3_2 \bar "|" \newMeasure c'''^4_3 d'''^1_1\sa "E"\sb "E" e''' fis'''^1
    \ottava #1 gis'''_1 ais'''^3 c''''^1_1 d'''' e'''' \bar "|"
    \newMeasure
    \break

    % p69 line 6
    \clef treble \key c \major \ottava #1 fis''''4 e'''' d'''' c'''' bes'''^3_2 aes''' \ottava #0
    ges'''^1_3 e'''^2_2 d''' \bar "|" \newMeasure c'''^4_4\sa "A"\sb "A" bes'' aes'' ges''^1
    e''^3_2\sa "A" d'' c''_4 bes' aes' \bar "||"
    \newMeasure
    \break
  }
}
