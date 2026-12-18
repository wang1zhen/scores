\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch13.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass \key c \major b,4\su "(2)" "1"\sb "III" cis^1 dis^2 f^4 g^1\sb "II" a^2 b^4 cis'^1\sb "I" dis'^2 \bar "|" \newMeasure
    \clef treble f'^4 g'^1 a'^2 b'^3 cis''^1 dis''^2 f''^3 g''^1 a''^2 \bar "|" \newMeasure
    \break

    \clef treble \key c \major b''4^3 a''^2 g''^1 f''^3 ees''^2 des''^1 b'^3 a'^2 g'^1 \bar "|" \newMeasure
    \clef bass f'^4 ees'^2 des'^1 b^4\sb "II" a^2 g^1 f^4\sb "III" ees^2 cis^1 \bar "||" \newMeasure
  }
}
