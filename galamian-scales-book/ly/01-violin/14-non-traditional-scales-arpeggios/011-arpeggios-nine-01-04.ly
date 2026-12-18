\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Nine-note arpeggio 1
    \clef treble \key c \major g4\cellStart c'^3 f'\cellEnd\gapStart a'^0\gapEnd d''^2 g'' b'' e'''^1 \ottava #1 a'''^3 \bar "|" \newMeasure
    cis''''^4 a''' \ottava #0 e''' b''^3 g'' d'' a'^0 f'^2 c' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 2
    \clef treble \key c \major aes4 des' ges' bes' ees''^1 aes'' c''' f'''^1 \ottava #1 bes'''^3 \bar "|" \newMeasure
    d''''^4 bes''' f''' \ottava #0 c'''^2 aes'' ees'' bes' ges' des' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 3
    \clef treble \key c \major a4 d' g' b' e''^1 a'' cis''' fis'''^1 \ottava #1 b'''^3 \bar "|" \newMeasure
    dis'''' b''' fis''' \ottava #0 cis'''^2_\markup \fontsize #-3 \bold \groupFinger "(3" a'' e''_\markup \fontsize #-3 \bold \groupFinger "0)" b' g' d' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 4
    \clef treble \key c \major bes4^2 ees' aes' c'' f''^1\sa "A" bes'' d''' \ottava #1 g'''^1 c''''^3 \bar "|" \newMeasure
    e'''' c'''' g''' \ottava #0 d'''^2 bes'' f'' c''^2 aes' ees' \bar "||" \newMeasure
  }
}
