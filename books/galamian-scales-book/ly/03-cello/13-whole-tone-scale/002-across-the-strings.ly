\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major c,4^0 d,^1 e,^2 fis,^4 gis,^1 ais,^2 c^4 d^0 e^1 fis^2 gis^4 ais^1 \bar "|" \newMeasure
    c'^2 bes^1 aes^4 ges^2 e^1 d^0 c^4 bes,^2 aes,^1 ges,^4 e,^2 d,^1 \bar "||" \newMeasure
    \break

    \clef bass \key c \major e,4^\thumbSign\sb "IV" fis,^1 gis,^2 ais,^3 c^\thumbSign\sb "III" d^1 e^2 fis^3 gis^\thumbSign\sb "II" ais^1 c'^2 d'^3 \bar "|" \newMeasure
    e'^\thumbSign\sb "I" d'^3\sb "II" c'^2 bes^1 aes^\thumbSign ges^3\sb "III" e^2 d^1 c^\thumbSign bes,^3\sb "IV" aes,^2 ges,^1 \bar "||" \newMeasure
    \break

    \clef bass \key c \major gis,4^\thumbSign\sb "IV" ais,^1 c^2 d^3 e^\thumbSign\sb "III" fis^1 gis^2 ais^3 c'^\thumbSign\sb "II" d'^1 e'^2 fis'^3 \bar "|" \newMeasure
    aes'^\thumbSign\sb "I" ges'^3\sb "II" e'^2 d'^1 c'^\thumbSign bes^3\sb "III" aes^2 ges^1 e^\thumbSign d^3\sb "IV" c^2 bes,^1 \bar "||" \newMeasure
    \break

    \clef bass \key c \major c4^\thumbSign\sb "IV" d^1 e^2 fis^3 gis^\thumbSign\sb "III" ais^1 \clef treble c'^2 d'^3 e'^\thumbSign\sb "II" fis'^1 gis'^2 ais'^3 \bar "|" \newMeasure
    c''^\thumbSign\sb "I" bes'^3\sb "II" aes'^2 ges'^1 e'^\thumbSign d'^3\sb "III" \clef bass c'^2 bes^1 aes^\thumbSign ges^3\sb "IV" e^2 d^1 \bar "||" \newMeasure
    \break

    \clef bass \key c \major e4^\thumbSign\sb "IV" fis^1 gis^2 ais^3 \clef treble c'^\thumbSign\sb "III" d'^1 e'^2 fis'^3 gis'^\thumbSign\sb "II" ais'^1 c''^2 d''^3 \bar "|" \newMeasure
    e''^\thumbSign\sb "I" d''^3\sb "II" c''^2 bes'^1 aes'^\thumbSign ges'^3\sb "III" e'^2 d'^1 \clef bass c'^\thumbSign bes^3\sb "IV" aes^2 ges^1 \bar "||" \newMeasure
    \break

    \clef bass \key c \major gis4^\thumbSign\sb "IV" ais^1 c'^2 d'^3 \clef treble e'^\thumbSign\sb "III" fis'^1 gis'^2 ais'^3 c''^\thumbSign\sb "II" d''^1 e''^2 fis''^3 \bar "|" \newMeasure
    aes''^\thumbSign\sb "I" ges''^3\sb "II" e''^2 d''^1 c''^\thumbSign bes'^3\sb "III" aes'^2 ges'^1 e'^\thumbSign d'^3\sb "IV" c'^2 bes^1 \bar "||" \newMeasure
    \break

    \clef treble \key c \major c'4^\thumbSign\sb "IV" d'^1 e'^2 fis'^3 gis'^\thumbSign\sb "III" ais'^1 c''^2 d''^3 e''^\thumbSign\sb "II" fis''^1 gis''^2 ais''^3 \bar "|" \newMeasure
    c'''^\thumbSign\sb "I" bes''^3\sb "II" aes''^2 ges''^1 e''^\thumbSign d''^3\sb "III" c''^2 bes'^1 aes'^\thumbSign ges'^3\sb "IV" e'^2 d'^1 \bar "|" \newMeasure \wholeNote c'1 \bar "||" \newMeasure
  }
}
