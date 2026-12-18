\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Nine-note arpeggio 5
    \clef alto \key c \major e4 a d' fis' b' e''^1 \clef treble gis'' cis'''^1 fis'''^3_\markup \fontsize #-3 \bold \groupFinger "(2" \bar "|" \newMeasure
    bes'''^4_\markup \fontsize #-3 \bold \groupFinger "3)" fis''' cis''' \clef alto gis''^2 e'' b' fis'^2 d' a \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 6
    \clef alto \key c \major f4^2 bes ees' g' c''^1 \clef treble f'' a'' d'''^1 g'''^2 \bar "|" \newMeasure
    b'''^3 g''' d''' \clef alto a''^2 f'' c'' g'^2 ees' bes \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 7
    \clef alto \key c \major c4\cellStart f^3_1\cellEnd\gapStart bes\gapEnd ees' aes'^1_2 des'' \clef treble ges''_3 ces'''^1_1 fes'''^3_3 \bar "|" \newMeasure
    a'''^4_3 fes''' ces''' \clef alto ges''^3_3 des''^1_1 aes' ees'^1 bes f \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 8
    \clef alto \key c \major cis4 fis^3 b e' a'^1 d'' \clef treble g'' c'''^1 f'''^3_\markup \fontsize #-3 \bold \groupFinger "(2" \bar "|" \newMeasure
    bes'''^4_\markup \fontsize #-3 \bold \groupFinger "3)" f''' c''' \clef alto g''^4 d'' a'^0 e' b fis \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 9
    \clef alto \key c \major d4 g c' f' bes'^1\sa "D" \clef treble ees''^3_\markup \fontsize #-3 \bold \groupFinger "(4" aes''^2_\markup \fontsize #-3 \bold \groupFinger "3)" des'''^1 ges'''^2 \bar "|" \newMeasure
    ces''''^3 ges''' des''' \clef alto aes''^2 ees'' bes'^1 f'^2 c' g \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 10
    \clef alto \key c \major ees4^1 aes des' ges' ces''^1 \clef treble \once \override NoteHead.font-size = #-3 \parenthesize b'! e''^3_\markup \fontsize #-3 \bold \groupFinger "(4" a''^2_\markup \fontsize #-3 \bold \groupFinger "3)" d'''^1 g'''^2 \bar "|" \newMeasure
    c''''^3 g''' d''' \clef alto a''^2 e'' ces''^1 ges'^2\sa "D" des' aes \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 11
    \clef alto \key c \major e4^1 a d' g' c''^1 \clef treble f''^3 bes''^2 ees'''^1 aes'''^2 \bar "|" \newMeasure
    des''''^3 aes''' ees''' \clef alto bes''^2 f'' c''^1 g'^2 d'\sa "G" a \bar "|" \newMeasure \set fingeringOrientations = #'(left) <e-1 d'-3 g'-2 f''-4>4 \bar "||" \newMeasure
  }
}
