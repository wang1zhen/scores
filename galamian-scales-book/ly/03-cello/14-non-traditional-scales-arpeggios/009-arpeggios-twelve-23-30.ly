\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 23
    \clef bass \key c \major d,4^1 f,^1 aes,^4 cis^2 e^1\sb "II" g^4 \clef treble c'^2 ees'^1 ges'^4 b'^1 d''^3 f''^1 \bar "|" \newMeasure
    bes''^3 f''^1 d''^3 b'^1 ges'^4 ees'^1 \clef bass c'^2 g^4 e^1 cis^2 aes,^4 f,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 24
    \clef bass \key c \major dis,4^1 fis,^4 a,^1 d^0 f^1 aes^4 \clef treble cis'^2 e'^1 g'^4 c''^1 dis''^3 fis''^1 \bar "|" \newMeasure
    b''^3 fis''^1 dis''^3 c''^1 g'^4 e'^1 \clef bass cis'^2 aes^4 f^1 d^0 a,^1 fis,^4 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 25
    \clef bass \key c \major c,4^0\cellStart e,^4 gis,^1\cellEnd\gapStart b,^4\gapEnd dis^1 g^1 \clef treble bes^4 d'^1 fis'^4 a'^1 cis''^3 eis''^1 \bar "|" \newMeasure
    gis''^3 eis''^1 cis''^3 a'^1 fis'^4 d'^1 \clef bass bes^4 g^1 dis^1 b,^4 gis,^1 e,^4 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 26
    \clef bass \key c \major des,4^1 f,^4 a,^1 c^4 e^3 gis^1 \clef treble b^3 dis'^1 g'^4 bes'^1 d''^3 fis''^1 \bar "|" \newMeasure
    a''^3 fis''^1 d''^3 bes'^1 g'^4 dis'^1 \clef bass b^3 gis^1 e^3 c^4 a,^1 f,^4 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 27
    \clef bass \key c \major d,4^1 fis,^4 ais,^1 cis^4 f^1 a^1 \clef treble c'^4 e'^1 gis'^4 b'^1 dis''^3 g''^1 \bar "|" \newMeasure
    bes''^3 g''^1 dis''^3 b'^1 gis'^4 e'^1 \clef bass c'^4 a^1 f^1 cis^4 ais,^1 fis,^4 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 28
    \clef bass \key c \major ees,4^2 g,^0 b,^3 d^0 fis^3 bes^1 \clef treble des'^3 f'^1 a'\su "(3)" "4" c''^1 e''^3 gis''^1 \bar "|" \newMeasure
    b''^3 gis''^1 e''^3 c''^1 a'\su "(3)" "4" f'^1 \clef bass des'^3 bes^1 fis^3 d^0 b,^3 g,^0 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 29
    \clef bass \key c \major c,4^0\cellStart ees,^3 aes,^1\cellEnd\gapStart cis^1\gapEnd e^4 a^2 \clef treble d'\su "(1)" \thumbSign\sb "II" f'\su "(3)" "2" bes'\su "(2)" "1" dis''^\thumbSign fis''^1 b''^3 \bar "|" \newMeasure
    e'''^4 b''^3 fis''^1 dis''^\thumbSign bes'^1 f'^2 \clef bass d'^\thumbSign a^2 e^4 cis^1 aes,^1 ees,^3 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 30
    \clef bass \key c \major cis,4^1 e,^4 a,^2 d^1 f^4 bes^2\sb "II" \clef treble dis'^1 fis'^3 b'^2\sb "I" e''^\thumbSign g''^1 c'''^3 \bar "|" \newMeasure
    f'''^4 c'''^3 g''^1 e''^\thumbSign b'^2 fis'^3 \clef bass dis'^1 bes^2 f^4 d^1 a,^2\sb "III" e,^4 \bar "||" \newMeasure
  }
}
