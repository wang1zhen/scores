\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 1
    \clef alto \key c \major c4\cellStart d e\cellEnd\gapStart f\gapEnd g a bes c' d' \bar "|" \newMeasure
    ees' f' g' aes'^1 bes' c'' des'' ees'' f'' \bar "|" \newMeasure
    \clef treble ges''^1 aes'' bes'' b''!^1 cis''' dis''' e'''^1 fis''' gis''' \bar "|" \newMeasure
    \break
    a'''^3 gis'''^3 fis''' e''' dis'''^3 cis''' b'' bes''^3 aes'' \bar "|" \newMeasure
    \clef alto ges'' f''^3 ees'' des'' c''^2 bes' aes' g' f' \bar "|" \newMeasure
    ees' d' c' bes a g f e d \bar "||" \newMeasure
    \break

    % Scale 2
    \clef alto \key c \major des4 ees f ges aes bes ces' des' ees' \bar "|" \newMeasure
    e'!^1 fis' gis' a' b' cis'' d''^1 e'' fis'' \bar "|" \newMeasure
    \clef treble g''^1 a'' b'' c'''^1 d''' e''' f'''^1 g''' a''' \bar "|" \newMeasure
    \break
    bes'''^3 a'''^3 g''' f''' e'''^3 d''' c''' b''^3 a'' \bar "|" \newMeasure
    \clef alto g'' fis''^3 e'' d'' cis''^2 b' a' gis' fis' \bar "|" \newMeasure
    e' ees'^1 des' ces' bes aes ges f ees \bar "||" \newMeasure
    \break

    % Scale 3
    \clef alto \key c \major d4 e fis g a b c' d' e' \bar "|" \newMeasure
    f'^1 g' a' bes' c'' d'' ees''^1 f'' g'' \bar "|" \newMeasure
    \clef treble aes''^1 bes'' c''' des'''^1 ees''' f''' ges'''^1 aes''' bes''' \bar "|" \newMeasure
    \break
    ces''''^3 bes'''^3 aes''' ges''' f'''^3 ees''' des''' c'''^3 bes'' \bar "|" \newMeasure
    aes'' g''^3 f'' ees'' d''^3 c'' bes' a' g' \bar "|" \newMeasure
    \clef alto f' e' d' c' b a g fis e \bar "||" \newMeasure
  }
}
