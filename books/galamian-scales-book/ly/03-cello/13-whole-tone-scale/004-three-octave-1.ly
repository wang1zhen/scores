\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major d,4^1_1 e,^2_1 fis,^4_2 gis,^1_4\sb "III" ais,^2_1 c^4_2 d^0_4 e^1_1 fis^2 \bar "|" \newMeasure
    gis^4 ais^1\sb "I" c'^2 \clef treble d'^4 e'^1 fis'^2 gis'^4 ais'^1 c''^2 \bar "|" \newMeasure
    \break

    \clef treble \key c \major d''4^3 c''^2 bes'^1 aes'^4 ges'^2 e'^1 d'^4 c'^2 bes^1 \bar "|" \newMeasure
    \clef bass aes^4 ges^2 e^1 d^0_4 c^4 bes,^2 aes,^1_4 ges,^4 e,^2 \bar "||" \newMeasure
  }
}
