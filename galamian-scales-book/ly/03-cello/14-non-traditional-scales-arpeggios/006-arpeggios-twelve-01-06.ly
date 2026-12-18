\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 1
    \clef bass \key c \major d,4^1\cellStart f,^4\cellEnd\gapStart a,^1\gapEnd c^4 e^1 g^1 \clef treble b^4 d'^1 fis'^4 a'^1 cis''^3 e''^1 \bar "|" \newMeasure
    gis''^3 e''^1 cis''^3 a'^1 fis'^4 d'^1 \clef bass b^4 g^1 e^4 c^1 a,^4 f,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 2
    \clef bass \key c \major ees,4^1 ges,^4 bes,^1 des^4 f^1 aes^1 \clef treble c'^4 ees'^1 g'^4 bes'^1 d''^3 f''^1 \bar "|" \newMeasure
    a''^3 f''^1 d''^3 bes'^1 g'^4 ees'^1 \clef bass c'^4 aes^1 f^4 des^1 bes,^4 ges,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 3
    \clef bass \key c \major e,4^1_3 g,^4_0 b,^1_3 d^4_0 fis^1_3 a^1_0 \clef treble cis'^4_3 e'^1 gis'^4 b'^1 dis''^3 fis''^1 \bar "|" \newMeasure
    ais''^3 fis''^1 dis''^3 b'^1 gis'^4 e'^1 \clef bass cis'^4_3 a^1_0 fis^4_3 d^1_0 b,^4_3 g,^1_0 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 4
    \clef bass \key c \major f,4^4 aes,^1 c^1 ees^1 g^4 bes^1 \clef treble d'^4 f'^1 a'^3 c''^1 e''^3 g''^1 \bar "|" \newMeasure
    b''^3 g''^1 e''^3 c''^1 a'^3 f'^1 \clef bass d'^4 bes^1 g^4 ees^1 c^4 aes,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 5
    \clef bass \key c \major d,4^1\cellStart fis,^1\cellEnd\gapStart a,^4\gapEnd cis^1 e^4 gis^1 \clef treble b^4 dis'^1 fis'^4 ais'^1 cis''^3 eis''^1 \bar "|" \newMeasure
    gis''^3 eis''^1 cis''^3 ais'^1 fis'^4 dis'^1 \clef bass b^4 gis^1 e^4 cis^1 a,^4 fis,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 6
    \clef bass \key c \major ees,4^2 g,^1 bes,^4 d^1 f^4 a^1 \clef treble c'^4 e'^1 g'^4 b'^1 d''^3 fis''^1 \bar "|" \newMeasure
    a''^3 fis''^1 d''^3 b'^1 g'^4 e'^1 \clef bass c'^4 a^1 f^4 d^1 bes,^4 g,^1 \bar "||" \newMeasure
  }
}
