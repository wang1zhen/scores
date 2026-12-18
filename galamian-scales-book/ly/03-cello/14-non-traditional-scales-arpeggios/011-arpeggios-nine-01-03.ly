\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Nine-note arpeggio 1
    \clef bass \key c \major c,4^0\cellStart f,^4 bes,^2\cellEnd\gapStart d^0\gapEnd g^2 c'^1 \clef treble e'^4 a'^\thumbSign d''^1 \bar "|" \newMeasure
    fis''^3 d''^1 a'^\thumbSign \clef bass e'^4 c'^1 g^2 d^4 bes,^1 f,^2 \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 2
    \clef bass \key c \major cis,4^1 fis,^3 b,^1 dis^4 gis^2 cis'^1 \clef treble f'^4 bes'^\thumbSign ees''^1 \bar "|" \newMeasure
    g''^3 ees''^1 bes'^\thumbSign \clef bass f'^4 cis'^1 gis^2 dis^4 b,^1 fis,^2 \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 3
    \clef bass \key c \major d,4^1 g,^0 c^1 e^4 a^2 d'^1 \clef treble fis'^4 b'^\thumbSign e''^1 \bar "|" \newMeasure
    gis''^3 e''^1 b'^\thumbSign \clef bass fis'^4 d'^1 a^2 e^4 c^1 g,^2 \bar "||" \newMeasure
  }
}
