\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 12
    \clef treble \key c \major a4\cellStart c' e'\cellEnd\gapStart g'^1\gapEnd bes' d'' f''^1 aes'' c''' \ottava #1 ees'''^3 ges'''^1 bes''' \bar "|" \newMeasure
    des''''^3 bes''' ges''' ees'''^3 \ottava #0 c''' aes'' f'' d''^3 bes' g' e' c' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 13
    \clef treble \key c \major bes4^1 des' f' gis'^1_\markup \fontsize #-3 \bold \groupFinger "(3" b' dis'' fis''^1_\markup \fontsize #-3 \bold \groupFinger "1)"\sb "A" a'' cis''' \ottava #1 e'''^3 g'''^1 b''' \bar "|" \newMeasure
    d'''' b''' g''' e'''^3 \ottava #0 cis''' a'' fis'' dis''^3 b' gis' f'^1 des'^3 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 14
    \clef treble \key c \major b4^1 d' fis' a'^1_\markup \fontsize #-3 \bold \groupFinger "(3" c'' e'' g''^1_\markup \fontsize #-3 \bold \groupFinger "1)"\sb "A" bes'' d''' \ottava #1 f''' aes'''^1 c''''^2 \bar "|" \newMeasure
    ees''''^3 c'''' aes''' f'''^3 \ottava #0 d''' bes'' g'' e''^3 c'' a' fis' d' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 15
    \clef treble \key c \major c'4^1 ees' g' bes'^1 des'' f'' aes''^1 ces''' ees''' \ottava #1 fis''' a'''^1 cis''''^2 \bar "|" \newMeasure
    e''''^3 cis'''' a''' fis'''^3 \ottava #0 ees'''^1 ces''' aes'' f''^3 des'' bes' g' ees' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 16
    \clef treble \key c \major g4\cellStart bes d'\cellEnd\gapStart fis'\gapEnd a' cis'' f''^1\sa "A" aes'' c''' \ottava #1 e''' g'''^1 b''' \bar "|" \newMeasure
    dis'''' b''' g''' e'''^3 \ottava #0 c''' aes'' f'' des''^2 a'^0 fis' d' bes \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 17
    \clef treble \key c \major gis4^1 b^2 dis'^1 g'^3 bes' d'' fis''^1\sa "A" a'' cis''' \ottava #1 f'''^3 aes'''^1 c''''^\markup \fontsize #-3 \bold \groupFinger "(2" \bar "|" \newMeasure
    e''''^\markup \fontsize #-3 \bold \groupFinger "3)" c'''' aes''' f'''^3 \ottava #0 cis'''^1 a'' fis'' d''^3 bes' g' dis' b \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 18
    \clef treble \key c \major a4 c' e' gis' b' dis'' g''^1\sa "A" bes'' d''' \ottava #1 fis''' a'''^1 cis''''^2 \bar "|" \newMeasure
    eis''''^3 cis'''' a''' fis'''^3 \ottava #0 d''' bes'' g'' dis''^3 b' gis' e' bis \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 19
    \clef treble \key c \major bes4^1 des' f' a' c'' e'' gis''^1\sa "A" b'' dis''' \ottava #1 g''' bes'''^1 d''''^2 \bar "|" \newMeasure
    fis''''^3 d'''' bes''' g'''^3 \ottava #0 dis''' b'' gis'' e''^3 c'' a' f' des' \bar "||" \newMeasure
  }
}
