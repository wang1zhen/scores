\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major d4^0 e^1 fis^2 gis^4 ais^1\sb "I" c'^2 d'^4 e'^1 fis'^2 \bar "|" \newMeasure
    \clef treble gis'^4 ais'^1 c''^2 d''^3 e''^1 fis''^2 gis''^3 ais''^1 c'''^2 \bar "|" \newMeasure
    \break

    \clef treble \key c \major d'''4^3 c'''^2 bes''^1 aes''^3 ges''^2 e''^1 d''^3 c''^2 bes'^1 \bar "|" \newMeasure
    \clef bass aes'^4 ges'^2 e'^1 d'^4 c'^2 bes^1 aes^4\sb "II" ges^2 e^1 \bar "|" \newMeasure \wholeNote d1 \bar "||" \newMeasure
  }
}
