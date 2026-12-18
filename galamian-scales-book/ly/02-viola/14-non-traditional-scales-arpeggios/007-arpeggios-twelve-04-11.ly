\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 4
    \clef alto \key c \major f4^1 aes c' ees' g' bes' d''^1\sa "D" \clef treble f'' a'' c''' e'''^1 g'''^2 \bar "|" \newMeasure
    b'''^3 g''' e''' c'''^3 a'' \clef alto f'' d'' bes'^3 g' ees' c' aes \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 5
    \clef alto \key c \major d4\cellStart fis\cellEnd\gapStart a\gapEnd cis' e' gis' b'^1\sa "D" \clef treble dis'' fis'' ais'' cis'''^1 eis'''^2 \bar "|" \newMeasure
    gis'''^3 eis''' cis''' ais''^3 fis'' \clef alto dis'' b' gis'^3 e' cis' a fis \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 6
    \clef alto \key c \major ees4^1 g bes d' f' a'_\markup \fontsize #-3 \bold \groupFinger "(0" c''^1\sa "D"_1\sb "A" \clef treble e'' g''_1 b'' d'''^1_1 fis'''^2_2 \bar "|" \newMeasure
    a'''^3_3 fis''' d''' b''^3_3 g'' \clef alto e''_3\sb "A" c'' a'^3_\markup \fontsize #-3 \bold \groupFinger "0)" f' d' bes g \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 7
    \clef alto \key c \major e4^1 gis b dis' fis' ais' cis''^1\sa "D" \clef treble eis'' \once \override NoteHead.font-size = #-3 \parenthesize f''! aes''^1 c''' ees'''^1 g'''^2 \bar "|" \newMeasure
    bes'''^3 g''' ees''' c'''^3 aes'' \clef alto f'' des'' bes'^3 ges' ees' ces' aes \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 8
    \clef alto \key c \major f4^1 a c' e' g' b' d''^1\sa "D" \clef treble fis'' a'' cis''' e'''^1 gis'''^2 \bar "|" \newMeasure
    b'''^3 gis''' e''' cis'''^3 a'' \clef alto fis'' d'' b'^3 g' e' c' a \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 9
    \clef alto \key c \major d4\cellStart f aes\cellEnd\gapStart c'\gapEnd ees' ges'^\markup \fontsize #-3 \bold "(2)" bes'^1\sa "D" \clef treble des'' fes''^1\sa "A" aes'' b''^1 d'''^2 \bar "|" \newMeasure
    fis'''^3 d''' b'' aes''^3 fes'' \clef alto des'' bes' ges'^3\sa "D" ees' c' aes f \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 10
    \clef alto \key c \major dis4 fis a cis' e' g'^\markup \fontsize #-3 \bold "(2)" b'^1\sa "D" \clef treble d'' f'' a'' c'''^1 ees'''^2 \bar "|" \newMeasure
    g'''^3 ees''' c''' a''^3 f'' \clef alto d'' b' g'^3 e' cis' a fis \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 11
    \clef alto \key c \major e4^1 g bes d' f' aes'^\markup \fontsize #-3 \bold "(2)" c''^1\sa "D" \clef treble ees'' ges'' bes'' cis'''^1 e'''^2 \bar "|" \newMeasure
    gis'''^3 e''' cis''' bes''^3 ges'' \clef alto ees'' c'' aes'^3 f' d' bes g \bar "||" \newMeasure
  }
}
