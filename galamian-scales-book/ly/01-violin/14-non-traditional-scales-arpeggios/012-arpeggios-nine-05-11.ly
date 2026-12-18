\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Nine-note arpeggio 5
    \clef treble \key c \major b4 e' a' cis'' fis'' b''^1 dis''' \ottava #1 gis'''^1 cis''''^3_\markup \fontsize #-3 \bold \groupFinger "(2" \bar "|" \newMeasure
    f''''^4_\markup \fontsize #-3 \bold \groupFinger "3)" cis'''' gis''' \ottava #0 dis'''^2 b'' fis'' cis''^2 a' e' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 6
    \clef treble \key c \major c'4^2 f' bes' d'' g''^1 c''' \ottava #1 e''' a'''^1 d''''^2 \bar "|" \newMeasure
    fis''''^3 d'''' a''' e'''^2 \ottava #0 c''' g'' d''^2 bes' f' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 7
    \clef treble \key c \major g4\cellStart c'^3_1\cellEnd\gapStart f'\gapEnd bes' ees''^1_2 aes'' des'''_3 \ottava #1 ges'''^1_1 ces''''^3_3 \bar "|" \newMeasure
    fes''''^4_3 ces'''' ges''' \ottava #0 des'''^3_3 aes''^1_1 ees'' bes'^1 f' c' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 8
    \clef treble \key c \major gis4 cis'^3 fis' b' e''^1 a'' d''' \ottava #1 g'''^1 c''''^3_\markup \fontsize #-3 \bold \groupFinger "(2" \bar "|" \newMeasure
    f''''^4_\markup \fontsize #-3 \bold \groupFinger "3)" c'''' g''' \ottava #0 d'''^4 a'' e''^0 b' fis' cis' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 9
    \clef treble \key c \major a4 d' g' c'' f''^1\sa "A" bes''^3_\markup \fontsize #-3 \bold \groupFinger "(4" ees'''^2_\markup \fontsize #-3 \bold \groupFinger "3)" \ottava #1 aes'''^1 des''''^2 \bar "|" \newMeasure
    ges''''^3 des'''' aes''' \ottava #0 ees'''^2 bes'' f''^1 c''^2 g' d' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 10
    \clef treble \key c \major bes4^1 ees' aes' des'' ges''^1 \once \override NoteHead.font-size = #-3 \parenthesize fis'' b''^3_\markup \fontsize #-3 \bold \groupFinger "(4" e'''^2_\markup \fontsize #-3 \bold \groupFinger "3)" \ottava #1 a'''^1 d''''^2 \bar "|" \newMeasure
    g''''^3 d'''' a''' \ottava #0 e'''^2 b'' ges''^1 des''^2\sa "A" aes' ees' \bar "||" \newMeasure
    \break

    % Nine-note arpeggio 11
    \clef treble \key c \major b4^1 e' a' d'' g''^1 c'''^3 \ottava #1 f'''^2 bes'''^1 ees''''^2 \bar "|" \newMeasure
    aes''''^3 ees'''' bes''' f'''^2 \ottava #0 c''' g''^1 d''^2 a'\sa "D" e' \bar "|" \newMeasure \set fingeringOrientations = #'(left) <b-1 a'-3 d''-2 c'''-4>4 \bar "||" \newMeasure
  }
}
