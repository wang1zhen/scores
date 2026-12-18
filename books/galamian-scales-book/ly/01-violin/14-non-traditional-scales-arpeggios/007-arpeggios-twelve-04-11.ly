\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 4
    \clef treble \key c \major c'4^1 ees' g' bes' d'' f'' a''^1\sa "A" c''' \ottava #1 e''' g''' b'''^1 d''''^2 \bar "|" \newMeasure
    fis''''^3 d'''' b''' g'''^3 \ottava #0 e''' c''' a'' f''^3 d'' bes' g' ees' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 5
    \clef treble \key c \major a4\cellStart cis'\cellEnd\gapStart e'\gapEnd gis' b' dis'' fis''^1\sa "A" ais'' cis''' \ottava #1 eis''' gis'''^1 bis'''^2 \bar "|" \newMeasure
    dis''''^3 bis''' gis''' eis'''^3 \ottava #0 cis''' ais'' fis'' dis''^3 b' gis' e' cis' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 6
    \clef treble \key c \major bes4^1 d' f' a' c'' e''_\markup \fontsize #-3 \bold \groupFinger "(0" g''^1\sa "A"_1\sb "E" b'' d'''_1 fis''' \ottava #1 a'''^1_1 cis''''^2_2 \bar "|" \newMeasure
    e''''^3_3 cis'''' a''' fis'''^3_3 \ottava #0 d''' b''_3\sb "E" g'' e''^3_\markup \fontsize #-3 \bold \groupFinger "0)" c'' a' f' d' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 7
    \clef treble \key c \major b4^1 dis' fis' ais' cis'' eis'' gis''^1\sa "A" bis'' \once \override NoteHead.font-size = #-3 \parenthesize c'''! ees'''^1 \ottava #1 g''' bes'''^1 d''''^2 \bar "|" \newMeasure
    f''''^3 d'''' bes''' g'''^3 \ottava #0 ees''' c''' aes'' f''^3 des'' bes' ges' ees' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 8
    \clef treble \key c \major c'4^1 e' g' b' d'' fis'' a''^1\sa "A" cis''' \ottava #1 e''' gis''' b'''^1 dis''''^2 \bar "|" \newMeasure
    fis''''^3 dis'''' b''' gis'''^3 \ottava #0 e''' cis''' a'' fis''^3 d'' b' g' e' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 9
    \clef treble \key c \major a4\cellStart c' ees'\cellEnd\gapStart g'\gapEnd bes' des''^\markup \fontsize #-3 \bold "(2)" f''^1\sa "A" aes'' ces'''^1\sa "E" ees''' \ottava #1 fis'''^1 a'''^2 \bar "|" \newMeasure
    cis''''^3 a''' fis''' \ottava #0 ees'''^3 ces''' aes'' f'' des''^3\sa "A" bes' g' ees' c' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 10
    \clef treble \key c \major ais4 cis' e' gis' b' d''^\markup \fontsize #-3 \bold "(2)" fis''^1\sa "A" a'' c''' e''' \ottava #1 g'''^1 bes'''^2 \bar "|" \newMeasure
    d''''^3 bes''' g''' e'''^3 \ottava #0 c''' a'' fis'' d''^3 b' gis' e' cis' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 11
    \clef treble \key c \major b4^1 d' f' a' c'' ees''^\markup \fontsize #-3 \bold "(2)" g''^1\sa "A" bes'' des''' f''' \ottava #1 gis'''^1 b'''^2 \bar "|" \newMeasure
    dis''''^3 b''' gis''' f'''^3 \ottava #0 des''' bes'' g'' ees''^3 c'' a' f' d' \bar "||" \newMeasure
  }
}
