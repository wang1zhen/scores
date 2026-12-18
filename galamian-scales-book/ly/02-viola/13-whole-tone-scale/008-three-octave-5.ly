\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p100 line 7
    \clef alto \key c \major d'4^2_1\sa "G"\sb "G" e' fis' gis' bes'^2_1\sb "D" c'' d''
    e''\sa "A" fis''\sb "A" \bar "|" \newMeasure \clef treble gis'' bes''^1_3 c'''_1 d'''^1 e'''_1
    fis''' gis'''^1_1 bes''' c'''' \bar "|"
    \newMeasure
    \break

    % p100 line 8
    \clef treble \key c \major d''''4 c'''' bes''' aes''' ges'''^3_2 e'''^2_1
    d'''_3 c'''^2 bes'' \bar "|" \newMeasure aes''^3_2 ges'' \clef alto e''^1_4\sb "D" d''^4\sa "D" c'' bes'
    aes'^1\sb "G" ges' e'^3_2 \bar "|" \newMeasure \wholeNote d'1 \bar "||"
    \newMeasure
    \break
  }
}
