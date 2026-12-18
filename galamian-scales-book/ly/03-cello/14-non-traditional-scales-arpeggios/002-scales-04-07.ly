\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 4
    \clef bass \key c \major ees,4_2 f,_4 g,_0 aes,^1 bes, c des ees^1 f \bar "|" \newMeasure
    ges aes^1 bes b! cis'^1 dis' e' fis'^1 gis' \bar "|" \newMeasure
    \clef treble a' b'^1 cis'' d'' e''^1 fis'' g'' a''^1 b'' \bar "|" \newMeasure
    \break
    c'''^3 b'' a'' g''^3 fis'' e'' d''^3 cis'' b' \bar "|" \newMeasure
    \clef bass a'^3 gis' fis' e'^4 dis' cis' b^4 bes aes \bar "|" \newMeasure
    ges^4 f ees des^4 c bes, aes,^4 g, f, \bar "||" \newMeasure
    \break

    % Scale 5
    \clef bass \key c \major c,4\cellStart d,^1 ees, f,\cellEnd\gapStart g,^0\gapEnd a,^1 bes, c d^0 \bar "|" \newMeasure
    e^1 f g a^0 b^1 c' d' e'^1 fis' \bar "|" \newMeasure
    \clef treble g' a'^1 b' cis'' d''^1 e'' fis'' gis''^1 a'' \bar "|" \newMeasure
    \break
    b''^3 a'' gis'' fis''^3 e'' d'' cis''^3 b' a' \bar "|" \newMeasure
    \clef bass g'^4 fis' e' d'^4 c'^2 b^1 a g^4 f^2 \bar "|" \newMeasure
    e d c bes, a, g, f, ees, d, \bar "||" \newMeasure
    \break

    % Scale 6
    \clef bass \key c \major c,4^0\cellStart des,^1 ees,^2 f,\cellEnd\gapStart g,^0\gapEnd aes,^1 bes,^2 c d^0 \bar "|" \newMeasure
    ees f g a^0 bes^1 c' d' e'^1 f' \bar "|" \newMeasure
    \clef treble g' a'^1 b' c'' d''^1 e'' fis'' g''^1 a'' \bar "|" \newMeasure
    \break
    b''^3 a'' g'' fis''^3 e'' d'' c''^3 b' a' \bar "|" \newMeasure
    \clef bass g'^4 f' e' d'^4 c' bes a^0 g^4 f \bar "|" \newMeasure
    ees^1 d^0 c bes, aes, g, f, ees, des, \bar "||" \newMeasure
    \break

    % Scale 7
    \clef bass \key c \major c,4^0\cellStart d,^1 ees,^2 f,^4 ges, aes,^2\cellEnd\gapStart bes,^4\gapEnd c^1 des \bar "|" \newMeasure
    ees e!^1 fis^2 gis ais^1 b^2 cis'^4 d'^1 e'^2 \bar "|" \newMeasure
    \clef treble fis' gis'^1 a' b' c''^1 d'' e'' fis''^1 g'' \bar "|" \newMeasure
    \break
    a''^3 g'' fis'' e''^3 d'' c'' b'^3 a' gis' \bar "|" \newMeasure
    \clef bass fis'^4 e' d' cis'^4 b^2 ais^1 gis^4 fis e \bar "|" \newMeasure
    ees^4 des c bes,^4 aes, ges, f,^4 ees, d, \bar "||" \newMeasure
  }
}
