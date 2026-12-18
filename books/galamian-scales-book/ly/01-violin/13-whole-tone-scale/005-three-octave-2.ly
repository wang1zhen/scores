\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p69 line 1
    \clef treble \key c \major c'4^2_1 d' e' fis'^1_4 gis'_1\sb "D" ais'^3_2 c''^1_3\sa "A" d''_4
    e''_1\sb "A" \bar "|" \newMeasure fis'' gis''^1 ais''^2_4 c'''^1\sb "E" d''' e''' \ottava #1
    fis'''^1_1 gis''' ais'''^3_3 \bar "|"
    \newMeasure
    \break

    % p69 line 2
    \clef treble \key c \major \ottava #1 c''''4 bes''' aes''' ges''' \ottava #0 e'''^3_3 d''' c'''
    bes''^2_4\sb "A" aes'' \bar "|" \newMeasure ges''^4_2 e''^3_1 d''_4\sb "D" c'' bes'^3 aes'
    ges'^1_4\sb "G" e'^4_3 d' \bar "||"
    \newMeasure
    \break
  }
}
