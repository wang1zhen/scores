\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 14
    \clef bass \key c \major ees,4^2 f, g,^0 aes, bes, c d^0 e^1 f g a^0 b \bar "|" \newMeasure
    \clef treble cis' d'^1 e' fis' gis'^1 ais' b' cis''^1 ees'' f'' g''^1 aes'' \bar "|" \newMeasure
    \break
    bes''^3 aes'' g'' f''^3 ees'' cis'' b'^3 ais' gis' fis'^4 e' d' \bar "|" \newMeasure
    \clef bass cis'^3 b a g^4 f e d c^4 bes, aes, g, f, \bar "||" \newMeasure
    \break

    % Scale 15
    \clef bass \key c \major c,4^0\cellStart d,^1 ees,^1 f,^3 ges,^4\cellEnd\gapStart a,^1\gapEnd b,^3 c^4 d^0 ees^1 fis^4 gis^1 \bar "|" \newMeasure
    a^2 b^4 c'^1 \clef treble ees'^4 f'^1 ges'^2 aes'^4 a'!^\thumbSign c''^2 d''^3 ees''^1 f''^2 \bar "|" \newMeasure
    \break
    ges''^3 f'' ees'' d''^3 c'' a'^\thumbSign aes'^4 ges'^2 f'^1 ees'^4 c'^1 b^4 \bar "|" \newMeasure
    \clef bass a^2 gis^1 fis^4 ees^1 d^4_0 c_4 b, a,^4 ges,^1_4 f,^4_4 ees,^2 d,^1 \bar "||" \newMeasure
    \break

    % Scale 16
    \clef bass \key c \major ees,4^2 f,^4 ges,^1 aes,^3 a,!^4 c^1 d ees f^1 ges a^4_0 b^1 \bar "|" \newMeasure
    \clef treble c'^2 d'^4 ees'^1 fis'^4 gis'^1 a'^2 b'^3 c''^\thumbSign ees''^2 f''^3 ges''^1 aes''^2 \bar "|" \newMeasure
    \break
    a''!^3 aes''^2 ges''^1 f''^3 ees''^2 c''^\thumbSign b'^3 a' gis' fis'^4 ees'^1 d'^4 \bar "|" \newMeasure
    \clef bass c'^2 b^1 a^0 ges^4 f^3 ees^1 d^0 c^4 a,^1 aes,^4 ges,^2 f,^1 \bar "||" \newMeasure
  }
}
