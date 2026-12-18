\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 12
    \clef alto \key c \major d4\cellStart f a\cellEnd\gapStart c'^1\gapEnd ees' g' bes'^1 des'' \clef treble f'' aes''^3 ces'''^1 ees''' \bar "|" \newMeasure
    ges'''^3 ees''' ces''' aes''^3 f'' \clef alto des'' bes' g'^3 ees' c' a f \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 13
    \clef alto \key c \major ees4^1 ges bes cis'^1_\markup \fontsize #-3 \bold \groupFinger "(3" e' gis' b'^1_\markup \fontsize #-3 \bold \groupFinger "1)"\sb "D" d'' \clef treble fis'' a''^3 c'''^1 e''' \bar "|" \newMeasure
    g''' e''' c''' a''^3 fis'' \clef alto d'' b' gis'^3 e' cis' bes^1 ges^3 \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 14
    \clef alto \key c \major e4^1 g b d'^1_\markup \fontsize #-3 \bold \groupFinger "(3" f' a' c''^1_\markup \fontsize #-3 \bold \groupFinger "1)"\sb "D" ees'' \clef treble g'' bes'' des'''^1 f'''^2 \bar "|" \newMeasure
    aes'''^3 f''' des''' bes''^3 g'' \clef alto ees'' c'' a'^3 f' d' b g \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 15
    \clef alto \key c \major f4^1 aes c' ees'^1 ges' bes' des''^1 fes'' \clef treble aes'' b'' d'''^1 fis'''^2 \bar "|" \newMeasure
    a'''^3 fis''' d''' b''^3 aes''^1 \clef alto fes'' des'' bes'^3 ges' ees' c' aes \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 16
    \clef alto \key c \major c4\cellStart ees g\cellEnd\gapStart b\gapEnd d' fis' bes'^1\sa "D" \clef treble des'' f'' a'' c'''^1 e''' \bar "|" \newMeasure
    gis''' e''' c''' a''^3 f'' \clef alto des'' bes' ges'^2 d'^0 b g ees \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 17
    \clef alto \key c \major cis4^1 e^2 gis^1 c'^3 ees' g' b'^1\sa "D" \clef treble d'' fis'' bes''^3 des'''^1 f'''^\markup \fontsize #-3 \bold \groupFinger "(2" \bar "|" \newMeasure
    a'''^\markup \fontsize #-3 \bold \groupFinger "3)" f''' des''' bes''^3 fis''^1 \clef alto d'' b' g'^3 ees' c' gis e \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 18
    \clef alto \key c \major d4 f a cis' e' gis' c''^1\sa "D" \clef treble ees'' g'' b'' d'''^1 fis'''^2 \bar "|" \newMeasure
    ais'''^3 fis''' d''' b''^3 g'' \clef alto ees'' c'' gis'^3 e' cis' a eis \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 19
    \clef alto \key c \major ees4^1 ges bes d' f' a' cis''^1\sa "D" \clef treble e'' gis'' c''' ees'''^1 g'''^2 \bar "|" \newMeasure
    b'''^3 g''' ees''' c'''^3 gis'' \clef alto e'' cis'' a'^3 f' d' bes ges \bar "||" \newMeasure
  }
}
