\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p100 line 3
    \clef alto \key c \major gis4^2_1\sb "G" ais^3 c' d'^1_0 e'_2 fis' gis'^1_1\sa "D" ais'^2_2
    c'' \bar "|" \newMeasure \clef treble d'' e''_2\sa "A"\sb "A" fis'' gis''^1_1 ais''^2 c'''
    d'''^1_1 e''' fis''' \bar "|"
    \newMeasure
    \break

    % p100 line 4
    \clef treble \key c \major gis'''4 fis''' e''' d''' c'''^3_3 bes'' aes''
    ges''^2_4\sb "D" e''^1_3 \bar "|" \newMeasure \clef alto d''^4\sa "D" c''_3 bes' aes'
    ges'^3_4\sa "G"\sb "G" e'^2 d' c'\su "(2)" "4"_3 bes \bar "||"
    \newMeasure
    \break
  }
}
