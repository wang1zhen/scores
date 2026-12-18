\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 8
    \clef bass \key c \major c,4^0\cellStart des,^1 ees, f, g,^0_1 aes,^1_2\cellEnd\gapStart bes,^2_4\gapEnd b,!^1 cis^2 \bar "|" \newMeasure
    dis eis^1 fis gis a^0 b^1 cis'^3 dis'^1 e' \bar "|" \newMeasure
    \clef treble fis' g'^1 a' b' cis''^1 d'' e'' f''^1 g'' \bar "|" \newMeasure
    \break
    a''^3 g'' f'' e''^3 d'' cis'' b'^3 a' g' \bar "|" \newMeasure
    \clef bass fis'^4 e'^2 dis'^1 cis'^3 b^1 a^0 gis^4 fis eis \bar "|" \newMeasure
    dis^4 cis b, bes,^4_2 aes, g, f,^4 ees,^2 des,^1 \bar "||" \newMeasure
    \break

    % Scale 9
    \clef bass \key c \major c,4\cellStart d, e,^1 f, g, aes, bes,\cellEnd\gapStart b,!^1\gapEnd cis^2 \bar "|" \newMeasure
    dis^4 e^1 fis^3 g^4 a^0 bes^1 c' d'^1 ees' \bar "|" \newMeasure
    \clef treble f' ges'^1 aes' a'! b'^1 cis'' d'' e''^1 f'' \bar "|" \newMeasure
    \break
    g''^3 f'' e'' d''^3 cis'' b' a'^3 gis' fis' \bar "|" \newMeasure
    \clef bass f'!^4 ees' d' c'^4 bes^2 a^1 g^4 fis^3 e^1 \bar "|" \newMeasure
    dis^4 cis^2 b,^1 bes,^2 aes,^1 g,^0 f,^4 e, d, \bar "||" \newMeasure
    \break

    % Scale 10
    \clef bass \key c \major d,4^1\cellStart ees, fis,^1 g,^2 aes,^3 b,^1 c^2\cellEnd\gapStart cis^3\gapEnd d^0 \bar "|" \newMeasure
    eis^2 fis^3 g ais^1 b^2 c'^3 des'^4 e'^1 f'^2 \bar "|" \newMeasure
    \clef treble ges'^3 a'^1 bes'^2 b'!^3 c''^1 dis''^2 e''^3 f''^1 gis'' \bar "|" \newMeasure
    \break
    a''^3 gis'' f'' e''^3 dis'' c'' ces''^3 bes' a' \bar "|" \newMeasure
    \clef bass ges'^3 f'^2 e'^1 des'^4 c'^3 b ais g^4 fis^3 \bar "|" \newMeasure
    eis^2 d^0 cis^4 c!^3 b,^2 aes,^1 g, fis,^4 ees,^1 \bar "||" \newMeasure
  }
}
