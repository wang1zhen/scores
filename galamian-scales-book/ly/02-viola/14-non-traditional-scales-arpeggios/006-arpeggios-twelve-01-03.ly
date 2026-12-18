\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 1
    \clef alto \key c \major d4\cellStart f\cellEnd\gapStart a\gapEnd c' e' g' b'^1\sa "D" d'' \clef treble fis'' a'' cis'''^1 e'''^2 \bar "|" \newMeasure
    gis'''^3 e''' cis''' a''^3\sa "A" fis'' \clef alto d'' b' g'^3 e' c' a f \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 2
    \clef alto \key c \major ees4^1 ges bes des' f' aes' c''^1\sa "D" ees'' \clef treble g'' bes'' d'''^1 f'''^2 \bar "|" \newMeasure
    a'''^3 f''' d''' bes''^3 g'' \clef alto ees'' c'' aes'^3 f' des' bes ges \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 3
    \clef alto \key c \major e4^1 g b d' fis' a' cis''^1\sa "D" e'' \clef treble gis'' b'' dis'''^1 fis'''^2 \bar "|" \newMeasure
    ais'''^3 fis''' dis''' b''^3 gis'' \clef alto e'' cis'' a'^3 fis' d' b g \bar "||" \newMeasure
  }
}
