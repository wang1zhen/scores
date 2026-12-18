\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 16
    \clef treble \key c \major g4\cellStart a bes c' des'\cellEnd\gapStart e'\gapEnd fis' g'^2 a' bes' cis''^1 dis'' \bar "|" \newMeasure
    e''^1 fis'' g'' bes'' c'''^1 des''' ees'''^3 fes'''^1 \ottava #1 g''' a''' bes''' c'''' \bar "|" \newMeasure
    \break
    des''''^4 c''''^4 bes''' a''' g''' fes'''^3 ees''' des''' \ottava #0 c'''^2 bes'' g'' fis'' \bar "|" \newMeasure
    e'' dis''^2 cis'' bes'^4 a' g' fis'^2 e' des' c' bes a \bar "||" \newMeasure
    \break

    % Scale 17
    \clef treble \key c \major bes4^1 c' des' ees' fes' g' a' bes' c'' des'' e''^1 fis'' \bar "|" \newMeasure
    g'' a'' bes''^1 cis'''^2 dis''' e'''^1 fis''' \ottava #1 g''' bes'''^1 c''''! des'''' ees'''' \bar "|" \newMeasure
    \break
    fes''''^4 ees''''^4 des'''' c'''' bes''' g'''^3 fis''' e'''! \ottava #0 dis'''^4 cis''' bes''^1 a''^3 \bar "|" \newMeasure
    g'' fis'' e''^0 des'' c'' bes' a' g' fes' ees' des' c' \bar "||" \newMeasure
  }
}
