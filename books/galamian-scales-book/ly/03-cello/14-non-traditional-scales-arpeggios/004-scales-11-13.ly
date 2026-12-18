\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 11
    \clef bass \key c \major c,4\cellStart d, e, f, g,^1\cellEnd\gapStart a,^1\gapEnd b,^3 cis^1 d^2 e^4 fis^1 gis \bar "|" \newMeasure
    ais b^1 cis' \clef treble ees' f'^1 g' aes' bes'^1 c'' d'' e''^1 f'' \bar "|" \newMeasure
    \break
    g''^3 f'' e'' d''^3 c'' bes' aes'^4 g' f' ees'^4 cis' b \bar "|" \newMeasure
    \clef bass ais^4 gis fis e^4 d^2 cis^1 b,^3 a, g, f, e, d, \bar "||" \newMeasure
    \break

    % Scale 12
    \clef bass \key c \major des,4^1 ees,^1 f,^3 ges,^4 aes,^1 bes, c d^0 ees^1 f g^1 a \bar "|" \newMeasure
    b c'^1 d'^2 \clef treble e'^4 fis'^1 gis' a' b'^1 des'' ees'' f''^1 ges'' \bar "|" \newMeasure
    \break
    aes''^3 ges''^2 f''^1 ees''^3 des''^2 b'^1 a'^3 gis' fis' e'^4 d' c'^1 \bar "|" \newMeasure
    \clef bass b^4 a g f^2 ees^1 d^0 c^4 bes, aes, ges,^4 f,^3 ees, \bar "||" \newMeasure
    \break

    % Scale 13
    \clef bass \key c \major d,4^1 e, fis,^4 g,^0 a, b, cis dis^1 e^2 fis^4 aes^1 bes^2 \bar "|" \newMeasure
    \clef treble c'^4 des'^1 ees' f' g'^1 a' bes' c''^1 d'' e'' fis''^1 g'' \bar "|" \newMeasure
    \break
    a''^3 g'' fis'' e''^3 d'' c'' bes'^3 a' g' f'^4 ees' des' \bar "|" \newMeasure
    \clef bass c'^4 bes aes fis^4 e dis cis^4 b, a, g, fis, e, \bar "||" \newMeasure
  }
}
