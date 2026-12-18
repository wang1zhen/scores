\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 28
    \clef treble \key c \major g4\cellStart bes ees'\cellEnd\gapStart aes'^1_4\gapEnd b'^3_1 e''_1 a''^1_3 c'''_1 f'''_3 \ottava #1 bes'''^1_1 des''''^2 ges''''^3 \bar "|" \newMeasure
    des'''' ges'''' des'''' bes''' f'''^2\sa "E"_3 \ottava #0 c'''_1 a''_3 e''^2_1 b' aes'^1_4 ees'^1 bes \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 29
    \clef treble \key c \major gis4 b^3_2 e' a'^1_0 c'' f''_1\sb "A" bes''^1_3 des''' \ottava #1 ges'''_3 ces''''^1_1 d''''^2 g''''^3 \bar "|" \newMeasure
    d'''' g'''' d'''' b''' fis'''^2_3 \ottava #0 cis'''_1 ais''_3 eis''^2_1 bis'_2 a'^1_0 e'^2\sa "D" b \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 30
    \clef treble \key c \major a4 c' f' bes'^1\sa "D" des'' ges'' b''^1 d'''^3 \ottava #1 g''' c''''^1 ees''''^2 aes''''^3 \bar "|" \newMeasure
    ees'''' aes'''' ees'''' c'''' g'''^2\sa "E" \ottava #0 d''' b'' ges''^2 des'' bes' f'^2 c' \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 31
    \clef treble \key c \major ais4 cis' fis' b'^1\sa "D" d'' g'' c'''^1 ees''' \ottava #1 aes''' des''''^1 e''''^2 a''''^3 \bar "|" \newMeasure
    e'''' a'''' e'''' des'''' aes'''^2 \ottava #0 ees''' c''' g''^2 d'' b' fis'^2 cis' \bar "||" \newMeasure
  }
}
