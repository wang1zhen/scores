\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 7
    \clef bass \key c \major e,4^4 gis,^1 b,^4 dis^1 fis^4 ais^1 \clef treble des'^4 f'^1 aes'^4 c''^1 ees''^3 g''^1 \bar "|" \newMeasure
    bes''^3 g''^1 ees''^3 c''^1 aes'\su "(4)" "3" f'^1 \clef bass des'^4 ais^1 fis^4 dis^1 b,^4 gis,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 8
    \clef bass \key c \major f,4^4\sb "IV" a,^1 c^3 e^1\sb "III" g^3 b^1\sb "II" \clef treble d'^3 fis'^1\sb "I" a'^3 cis''^1 e''^3 gis''^1 \bar "|" \newMeasure
    b''^3 gis''^1 e''^3 cis''^1 a'^3 fis'^1 \clef bass d'^4_3 b^1_1 g^4_3 e^1_1 c^4_3 a,^1_1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 9
    \clef bass \key c \major d,4^1\cellStart f,^4 aes,^1\cellEnd\gapStart c^4\gapEnd ees^1 ges^4 \clef treble bes^1 cis'^1 e'^4 gis'^1 b'^3 d''^1 \bar "|" \newMeasure
    fis''^3 d''^1 b'^3 gis'^1 e'^4 cis'^1 \clef bass bes^4 ges^1 ees^4 c^1 aes,^4 f,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 10
    \clef bass \key c \major dis,4^2 fis,^1 a,^4 cis^1 e^4 g^1 \clef treble b^4 d'^1 f'^4 a'^1 c''^3 ees''^1 \bar "|" \newMeasure
    g''^3 ees''^1 c''^3 a'^1 f'^4 d'^1 \clef bass b^4 g^1 e^4 cis^1 a,^4 fis,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 11
    \clef bass \key c \major e,4^3 g,^1 bes,^4 d^1 f^4 aes^1 \clef treble c'^4 ees'^1 ges'^4 bes'^1 des''^3 e''^1 \bar "|" \newMeasure
    gis''^3 e''^1 des''^3 bes'^1 ges'^4 ees'^1 \clef bass c'^4 aes^1 f^4 d^1 bes,^4 g,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 12
    \clef bass \key c \major f,4^4 aes,^1 ces^4 ees^1 ges^4 a^1 \clef treble cis'^4 e'^1 g'^4 b'^1 d''^3 f''^1 \bar "|" \newMeasure
    a''^3 f''^1 d''^3 b'^1 g'^4 e'^1 \clef bass cis'^4 a^1 ges^4 ees^1 ces^4 aes,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 13
    \clef bass \key c \major d,4^1\cellStart f,^1 a,^4\cellEnd\gapStart c^1\gapEnd ees^4 g^1 \clef treble bes^4 des'^1 f'^4 aes'^1 ces''^3 ees''^1 \bar "|" \newMeasure
    ges''^3 ees''^1 ces''^3 aes'^1 f'^4 des'^1 \clef bass bes^4 g^1 ees^4 c^1 a,^4 f,^1 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 14
    \clef bass \key c \major dis,4^1 fis,^1 ais,^4 cis^1 e^4 gis^1 \clef treble b^4 d'^1 fis'^4 a'^1 c''^3 e''^1 \bar "|" \newMeasure
    g''^3 e''^1 c''^3 a'^1 fis'^4 d'^1 \clef bass b^4 gis^1 e^4 cis^1 ais,^4 fis,^1 \bar "||" \newMeasure
  }
}
