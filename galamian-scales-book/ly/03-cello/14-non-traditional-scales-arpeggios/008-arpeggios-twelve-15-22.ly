\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 15
    \clef bass \key c \major e,4^3 g, b, d f a^1 \clef treble c'^4 ees'^1 g'^4 bes'^1 des''^3 f''^1 \bar "|" \newMeasure
    aes''^3 f''^1 des''^3 bes'^1 g'^4 ees'^1 \clef bass c'^4 a^1 f d b, g, \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 16
    \clef bass \key c \major eis,4^4 gis,^1 bis,^4 dis^1\sb "II" fis^4 ais^1 \clef treble cis'^4 e'^1\sb "I" gis'^4 b'^1 d''^3 fis''^1 \bar "|" \newMeasure
    a''^3 fis''^1 d''^3 b'^1 gis'^4 e'^1 \clef bass cis'^4 ais^1 fis^4 dis^1 bis,^4 gis,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 17
    \clef bass \key c \major c,4^0\cellStart ees,^2 g,^1\cellEnd\gapStart b,\gapEnd d^0 fis^3 \clef treble ais^1\sb "II" cis'^4 f'^1\sb "I" a'^1 c''^3 e''^1 \bar "|" \newMeasure
    gis''^3 e''^1 c''^3 a'^1 f'^1 cis'^4\sb "II" \clef bass ais^1 fis^3 d^0 b,^3 g,^0 ees,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 18
    \clef bass \key c \major cis,4^1 e,^4 gis,^1 c^1 ees^4 g^1 \clef treble b^4 d'^1 fis'^4 ais'^1 cis''^3 f''^1 \bar "|" \newMeasure
    a''^3 f''^1 cis''^3 ais'^1 fis'^4 d'^1 \clef bass b^4 g^1 ees^4 c^1 gis,^4 e,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 19
    \clef bass \key c \major d,4^1 f,^4 a,^3 cis^1 e^3 aes^1 \clef treble c'^4 ees'^1 g'^4 b'^1 d''^3 fis''^1 \bar "|" \newMeasure
    ais''^3 fis''^1 d''^3 b'^1 g'^4 ees'^1 \clef bass c'^4 aes^1 e^3 cis^1 a,^4 f,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 20
    \clef bass \key c \major ees,4^2 ges,^1 bes,^4 d^1 f^4 a^1 \clef treble cis'^4 e'^1 aes'^4 c''^1 ees''^3 g''^1 \bar "|" \newMeasure
    b''^3 g''^1 ees''^3 c''^1 aes'^4 e'^1 \clef bass cis'^4 a^1 f^4 d^1 bes,^4 ges,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 21
    \clef bass \key c \major c,4\cellStart ees,^1 ges,^4\cellEnd\gapStart b,^2\gapEnd d^0 f^3 \clef treble bes^1 des'^1 e'^4 a'^1 c''^3 ees''^1 \bar "|" \newMeasure
    aes''^3 ees''^1 c''^3 a'^1 e'^4 des'^1 \clef bass bes^1 f^3 d^0 b,^2 ges,^4 ees,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 22
    \clef bass \key c \major cis,4^1 e,^3 g,^0 c^4 dis^1 fis^4 \clef treble b^2 d'^1 f'^4 ais'^1 cis''^3 e''^1 \bar "|" \newMeasure
    a''^3 e''^1 cis''^3 ais'^1 f'^4 d'^1 \clef bass b^2 fis^4 dis^1 c^4 g,^0 e,^3 \bar "||" \newMeasure
  }
}
