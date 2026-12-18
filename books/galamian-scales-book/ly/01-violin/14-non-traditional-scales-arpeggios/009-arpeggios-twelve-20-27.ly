\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 20
    \clef treble \key c \major g4\cellStart bes^1 des'\cellEnd\gapStart ges'\gapEnd a'^1 c'' f'' gis''^1 b'' e''' \ottava #1 g'''^1 bes'''^2 \bar "|" \newMeasure
    ees''''^3 bes''' g''' \ottava #0 e'''^2 b'' gis'' f''^2 c'' a' ges'^2 des' bes \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 21
    \clef treble \key c \major gis4 b d'^0 g' bes'^1\sa "D" cis''^3 fis'' a''^1 c''' \ottava #1 f''' gis'''^1 b'''^2 \bar "|" \newMeasure
    e''''^3 b''' gis''' \ottava #0 f'''^2 c''' a'' fis''^2 cis'' ais' g'^3 d' b \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 22
    \clef treble \key c \major a4 c'^1 ees' aes' b'^1\sa "D" d'' g'' bes''^1_\markup \fontsize #-3 \bold \groupFinger "(4" cis'''^3_1\sb "E" \ottava #1 fis''' a'''^1_\markup \fontsize #-3 \bold \groupFinger "1)" c''''^2 \bar "|" \newMeasure
    f''''^3 c'''' a''' fis'''^2 \ottava #0 cis''' bes'' g''^2 d'' b' aes'^2 ees' c' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 23
    \clef treble \key c \major ais4 cis'^1 e' a' c''^1 ees'' aes'' b''^1 d''' \ottava #1 g''' bes'''^1 des''''^2 \bar "|" \newMeasure
    fis''''^3 cis'''' bes''' g'''^2 \ottava #0 d''' b'' gis''^2 ees'' bis' a'^2 e' cis' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 24
    \clef treble \key c \major g4\cellStart b dis'^1\cellEnd\gapStart fis'^2\gapEnd ais'^1 d''^3 f''^1\sa "A" a'' cis''' e''' \ottava #1 gis'''^1 c''''^2 \bar "|" \newMeasure
    ees''''^3 c'''' aes''' \ottava #0 e'''^3 cis''' a'' f'' d''^3 bes' ges' ees' b \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 25
    \clef treble \key c \major aes4 c' e' g' b' dis'' fis''^1\sa "A" ais'' d'''^1 \ottava #1 f''' a'''^1 cis''''^2 \bar "|" \newMeasure
    e''''^3 cis'''' a''' f'''^3 \ottava #0 d''' ais''^3 fis'' dis''^3 b' g' e' c' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 26
    \clef treble \key c \major a4 cis'^3 f'^1 aes' c'' e'' g''^1\sa "A" b'' dis''' \ottava #1 fis''' ais'''^1 d''''^2 \bar "|" \newMeasure
    f''''^3 d'''' ais''' fis'''^3 \ottava #0 dis''' b'' g'' e''^3 c'' aes' f' des' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 27
    \clef treble \key c \major bes4^1 d' fis' a' cis'' f''^3 aes''^1\sa "A" c''' e'''^1 \ottava #1 g''' b'''^1 dis''''^2 \bar "|" \newMeasure
    fis''''^3 dis'''' b''' g'''^3 \ottava #0 e''' c''' aes'' f''^3 cis''^1 a'^3 fis' d' \bar "||" \newMeasure
  }
}
