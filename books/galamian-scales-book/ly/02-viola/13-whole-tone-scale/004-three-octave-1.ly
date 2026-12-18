\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % p99 line 6
    \clef alto \key c \major d4^2_1 e fis gis^1_4 ais_1\sb "G" c' d'^0 e'^2_4 fis'^3_1\sb "D"
    \bar "|" \newMeasure gis'^4_2 ais'^1_3\sa "A" c''_4 d''^1_1\sb "A" e'' \clef treble fis'' gis''^1_1 ais'' c'''
    \bar "|"
    \newMeasure
    \break

    % p99 line 7
    \clef treble \key c \major d'''4 c''' bes'' aes'' ges''^3_3 \clef alto e''^2_2 d'' c''^2_4 bes' \bar "|"
    \newMeasure aes'^4 ges'^3_1 e'^2_4 d'^0 c'^3 bes aes_4 ges^4_3 e^3_2 \bar "||"
    \newMeasure
    \break
  }
}
