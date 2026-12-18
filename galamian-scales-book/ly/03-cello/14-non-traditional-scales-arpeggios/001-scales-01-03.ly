\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 1
    \clef bass \key c \major c,4\cellStart d, e,^1\cellEnd\gapStart f,\gapEnd g,^0 a,^1 bes, c d \bar "|" \newMeasure
    ees^1 f g^1 aes bes c'^1 des' ees' f'^1 \bar "|" \newMeasure
    \clef treble fis'^2 gis'^4 ais'^1 b' cis''^1 dis''^2 e''^3 fis''^1 gis''^2 \bar "|" \newMeasure
    \break
    a''^3 gis'' fis'' e''^3 dis'' cis'' b'^2 bes'^1 aes'^4 \bar "|" \newMeasure
    \clef bass ges'^2 f'^1 ees'^4 des' c' bes^4 aes g f^2 \bar "|" \newMeasure
    ees d c bes, a, g, f, e, d, \bar "||" \newMeasure
    \break

    % Scale 2
    \clef bass \key c \major des,4^1 ees, f, fis,^1 gis, ais, b,^1 cis dis \bar "|" \newMeasure
    e^1 fis gis a^0 b cis' d' e'^1 fis' \bar "|" \newMeasure
    \clef treble g' a'^1 b' c'' d''^1 e'' f'' g''^1 a'' \bar "|" \newMeasure
    \break
    bes''^3 a'' g'' f''^3 e'' d'' c''^3 b' a' \bar "|" \newMeasure
    \clef bass g'^4 fis' e' d'^4 cis' b a gis^4 fis \bar "|" \newMeasure
    e ees^4 des ces bes,^4 aes, ges, f,^4 ees, \bar "||" \newMeasure
    \break

    % Scale 3
    \clef bass \key c \major d,4^1 e, fis, g,^0 a,^1 b, c d^1 e \bar "|" \newMeasure
    f g^1 a bes c'^1 d' ees' f'^1 g' \bar "|" \newMeasure
    \clef treble aes'\su "(3)" "4" bes'^1 c'' des'' ees''^1 f'' ges'' aes''^1 bes'' \bar "|" \newMeasure
    \break
    ces'''^3 bes'' aes'' ges''^3 f'' ees'' des''^3 c'' bes' \bar "|" \newMeasure
    \clef bass aes'\su "(3)" "4" g' f' ees'^4 d' c' bes^4 a g \bar "|" \newMeasure
    f^4 e d c^4 b, a, g,^0 fis,^4 e,^2 \bar "||" \newMeasure
  }
}
