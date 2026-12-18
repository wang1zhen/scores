\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major d,4^1 c,^0 d,^1 e,\su "(2)" "3" fis,^1 gis,^2 ais,^4 c^1 d^2 e^3 fis^1 gis^2 \bar "|" \newMeasure
    bes^3 aes^2 ges^1 e^3 d^2 c^1 bes,^4 aes,^2 ges,^1 e,^3 d,^1 c,^0 \bar "||" \newMeasure
    \break

    \clef bass \key c \major dis,4^2 cis,^1 dis,^2 f,^4 g,^1 a,^2 b,^4 cis^1 dis^2 f^3 g^1 a^2 \bar "|" \newMeasure
    b^3 a^2 g^1 f^3 ees^2 des^1 b,^4 a,^2 g,^1 f,^4 ees,^2 des,^1 \bar "||" \newMeasure
    \break

    \clef bass \key c \major e,4^2 d,^1 e,^2 fis,^4 gis,^1 ais,^2 c\su "(3)" "4" d^1 e^2 fis^3 gis^1 ais^2 \bar "|" \newMeasure
    c'^3 bes^2 aes^1 ges^3 e^2 d^1 c\su "(3)" "4" bes,^2 aes,^1 ges,^4 e,^2 d,^1 \bar "||" \newMeasure
  }
}
