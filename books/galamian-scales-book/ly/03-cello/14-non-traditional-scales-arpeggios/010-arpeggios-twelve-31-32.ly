\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 31
    \clef bass \key c \major d,4^1 f,^4 bes,^2\sb "III" dis^1 fis^4 b^2\sb "II" \clef treble e'^1 g'^3 c''^2\sb "I" f''^\thumbSign aes''^1 des'''^3 \bar "|" \newMeasure
    ges'''^4 des'''^3 aes''^1 f''^\thumbSign c''^2 g'^3 \clef bass e'^1 b^2 fis^4 dis^1 bes,^2 f,^4 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 32
    \clef bass \key c \major dis,4^1 fis,^4 b,^2\sb "III" e^1 g^3 c'^2\sb "II" \clef treble f'^1 aes'^3 des''^2\sb "I" fis''^\thumbSign a''^1 d'''^3 \bar "|" \newMeasure
    g'''^4 d'''^3 a''^1 fis''^\thumbSign des''^2 aes'^3 \clef bass f'^1 c'^2 g^3 e^1 b,^2 fis,^4 \bar "||" \newMeasure
  }
}
