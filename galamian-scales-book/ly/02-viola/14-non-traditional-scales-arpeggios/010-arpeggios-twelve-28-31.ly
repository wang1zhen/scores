\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 28
    \clef alto \key c \major c4\cellStart ees aes\cellEnd\gapStart des'^1_4\gapEnd e'^3_1 a'_1 d''^1_3 \clef treble f''_1 bes''_3 ees'''^1_1 ges'''^2 ces''''^3 \bar "|" \newMeasure
    ges''' ces'''' ges''' ees''' bes''^2\sa "A"_3 \clef alto f''_1 d''_3 a'^2_1 e' des'^1_4 aes^1 ees \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 29
    \clef alto \key c \major cis4 e^3_2 a d'^1_0 f' bes'_1\sb "D" ees''^1_3 \clef treble ges'' ces'''_3 fes'''^1_1 g'''^2 c''''^3 \bar "|" \newMeasure
    g''' c'''' g''' e''' b''^2_3 \clef alto fis''_1 dis''_3 ais'^2_1 eis'_2 d'^1_0 a^2\sa "G" e \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 30
    \clef alto \key c \major d4 f bes ees'^1\sa "G" ges' ces'' e''^1 \clef treble g''^3 c''' f'''^1 aes'''^2 des''''^3 \bar "|" \newMeasure
    aes''' des'''' aes''' f''' c'''^2\sa "A" \clef alto g'' e'' ces''^2 ges' ees' bes^2 f \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 31
    \clef alto \key c \major dis4 fis b e'^1\sa "G" g' c'' f''^1 \clef treble aes'' des''' ges'''^1 a'''^2 d''''^3 \bar "|" \newMeasure
    a''' d'''' a''' ges''' des'''^2 \clef alto aes'' f'' c''^2 g' e' b^2 fis \bar "||" \newMeasure
  }
}
