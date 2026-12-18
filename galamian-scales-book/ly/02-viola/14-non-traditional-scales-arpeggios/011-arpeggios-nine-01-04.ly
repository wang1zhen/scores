\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Nine-note arpeggio 1
    \clef alto \key c \major c4\cellStart f^3 bes\cellEnd\gapStart d'^0\gapEnd g'^2 c'' \clef treble e'' a''^1 d'''^3 \bar "|" \newMeasure
    fis'''^4 d''' a'' \clef alto e''^3 c'' g' d'^0 bes^2 f \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 2
    \clef alto \key c \major des4 ges ces' ees' aes'^1 des'' \clef treble f'' bes''^1 ees'''^3 \bar "|" \newMeasure
    g'''^4 ees''' bes'' \clef alto f''^2 des'' aes' ees' ces' ges \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 3
    \clef alto \key c \major d4 g c' e' a'^1 d'' \clef treble fis'' b''^1 e'''^3 \bar "|" \newMeasure
    gis''' e''' b'' \clef alto fis''^2_\markup \fontsize #-3 \bold \groupFinger "(3" d'' a'_\markup \fontsize #-3 \bold \groupFinger "0)" e' c' g \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 4
    \clef alto \key c \major ees4^2 aes des' f' bes'^1\sa "D" ees'' \clef treble g'' c'''^1 f'''^3 \bar "|" \newMeasure
    a''' f''' c''' \clef alto g''^2 ees'' bes' f'^2 des' aes \bar "||" \newMeasure
  }
}
