\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Nine-note arpeggio 4
    \clef bass \key c \major ees,4^2 aes,^2 des^1 f^4 bes^2 \clef treble ees'^1 g'^4 c''^\thumbSign f''^1 \bar "|" \newMeasure
    a''^3 f''^1 c''^\thumbSign g'^4 ees'^1 \clef bass bes^2 f^4 des^1 aes,^2\sb "III" \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 5
    \clef bass \key c \major e,4^4 a,^2\sb "IV" d^1 fis^4 b^2 \clef treble e'^1 gis'^4 cis''^\thumbSign fis''^1 \bar "|" \newMeasure
    ais''^3 fis''^1 cis''^\thumbSign gis'^4 e'^1 \clef bass b^2 fis^4 d^1 a,^2 \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 6
    \clef bass \key c \major f,4^4 bes,^2\sb "III" ees^1 g^4 c'^2 \clef treble f'^1 a'^3 d''^\thumbSign g''^1 \bar "|" \newMeasure
    b''^3 g''^1 d''^\thumbSign a'^3 f'^1 \clef bass c'^2 g^4 ees^1 bes,^2 \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 7
    \clef bass \key c \major c,4\cellStart f,^4\cellEnd\gapStart bes,^2\sb "III"\gapEnd ees^2 aes^1\sb "II" \clef treble des'^\thumbSign\sb "I" fis'^3 b'^\thumbSign e''^1 \bar "|" \newMeasure
    a''^3 e''^1 b'^\thumbSign fis'^3 des'^\thumbSign \clef bass aes^1\sb "II" ees^2\sb "III" bes,^2 f,^4\sb "IV" \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 8
    \clef bass \key c \major cis,4^1 fis,^4 b,^2\sb "III" e^2 a^1\sb "II" \clef treble d'^\thumbSign\sb "I" g'^3 c''^\thumbSign f''^1 \bar "|" \newMeasure
    bes''^3 f''^1 c''^\thumbSign g'^3 d'^\thumbSign \clef bass a^1\sb "II" e^2\sb "III" b,^2 fis,^4\sb "IV" \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 9
    \clef bass \key c \major d,4^1 g,^4 c^2\sb "III" f^2 bes^1\sb "II" \clef treble ees'^\thumbSign\sb "I" gis'^3 cis''^\thumbSign fis''^1 \bar "|" \newMeasure
    b''^3 fis''^1 cis''^\thumbSign gis'^3 ees'^\thumbSign \clef bass bes^1\sb "II" f^2\sb "III" c^2 g,^4\sb "IV" \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 10
    \clef bass \key c \major ees,4^1 aes,^4 des^2\sb "III" ges^2 ces'^1\sb "II" \clef treble e'^\thumbSign\sb "I" a'^3 d''^\thumbSign g''^1 \bar "|" \newMeasure
    c'''^3 g''^1 d''^\thumbSign a'^3 e'^\thumbSign \clef bass ces'^1\sb "II" ges^2\sb "III" des^2 aes,^4\sb "IV" \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 11
    \clef bass \key c \major e,4^1 a,^4 d^2\sb "III" g^2 c'^1\sb "II" \clef treble f'^\thumbSign\sb "I" bes'^3 ees''^\thumbSign aes''^1 \bar "|" \newMeasure
    des'''^3 aes''^1 ees''^\thumbSign bes'^3 f'^\thumbSign \clef bass c'^1\sb "II" g^2\sb "III" d^2 a,^4\sb "IV" \bar "|" \newMeasure \wholeNote <c, g, e c'>1 \bar "||" \newMeasure
  }
}
