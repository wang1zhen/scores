\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 1
    \clef treble \key c \major a4\cellStart c'\cellEnd\gapStart e'\gapEnd g' b' d'' fis''^1\sa "A" a'' cis''' e''' \ottava #1 gis'''^1 b'''^2 \bar "|" \newMeasure
    dis''''^3 b''' gis''' e'''^3\sa "E" \ottava #0 cis''' a'' fis'' d''^3 b' g' e' c' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 2
    \clef treble \key c \major bes4^1 des' f' aes' c'' ees'' g''^1\sa "A" bes'' d''' f''' \ottava #1 a'''^1 c''''^2 \bar "|" \newMeasure
    e''''^3 c'''' a''' f'''^3 \ottava #0 d''' bes'' g'' ees''^3 c'' aes' f' des' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 3
    \clef treble \key c \major b4^1 d' fis' a' cis'' e'' gis''^1\sa "A" b'' dis''' fis''' \ottava #1 ais'''^1 cis''''^2 \bar "|" \newMeasure
    eis''''^3 cis'''' ais''' fis'''^3 \ottava #0 dis''' b'' gis'' e''^3 cis'' a' fis' d' \bar "||" \newMeasure
  }
}
