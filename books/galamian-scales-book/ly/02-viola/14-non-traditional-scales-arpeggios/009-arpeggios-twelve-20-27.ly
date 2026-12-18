\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Twelve-note arpeggio 20
    \clef alto \key c \major c4\cellStart ees^1 ges\cellEnd\gapStart ces'\gapEnd d'^1 f' bes' \clef treble cis''^1 e'' a'' c'''^1 ees'''^2 \bar "|" \newMeasure
    aes'''^3 ees''' c''' a''^2 e'' \clef alto cis'' bes'^2 f' d' ces'^2 ges ees \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 21
    \clef alto \key c \major cis4 e g^0 c' ees'^1\sa "G" fis'^3 b' \clef treble d''^1 f'' bes'' cis'''^1 e'''^2 \bar "|" \newMeasure
    a'''^3 e''' cis''' bes''^2 f'' \clef alto d'' b'^2 fis' dis' c'^3 g e \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 22
    \clef alto \key c \major d4 f^1 aes des' e'^1\sa "G" g' c'' \clef treble ees''^1_\markup \fontsize #-3 \bold \groupFinger "(4" fis''^3_1\sb "A" b'' d'''^1_\markup \fontsize #-3 \bold \groupFinger "1)" f'''^2 \bar "|" \newMeasure
    bes'''^3 f''' d''' b''^2 fis'' \clef alto ees'' c''^2 g' e' des'^2 aes f \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 23
    \clef alto \key c \major dis4 fis^1 a d' f'^1 aes' des'' \clef treble e''^1 g'' c''' ees'''^1 ges'''^2 \bar "|" \newMeasure
    b'''^3 fis''' ees''' c'''^2 g'' \clef alto e'' cis''^2 aes' eis' d'^2 a fis \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 24
    \clef alto \key c \major c4\cellStart e gis^1\cellEnd\gapStart b^2\gapEnd dis'^1 g'^3 bes'^1\sa "D" \clef treble d'' fis'' a'' cis'''^1 f'''^2 \bar "|" \newMeasure
    aes'''^3 f''' des''' a''^3 fis'' \clef alto d'' bes' g'^3 ees' ces' aes e \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 25
    \clef alto \key c \major des4 f a c' e' gis' b'^1\sa "D" \clef treble dis'' g''^1 bes'' d'''^1 fis'''^2 \bar "|" \newMeasure
    a'''^3 fis''' d''' bes''^3 g'' \clef alto dis''^3 b' gis'^3 e' c' a f \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 26
    \clef alto \key c \major d4 fis^3 bes^1 des' f' a' c''^1\sa "D" \clef treble e'' gis'' b'' dis'''^1 g'''^2 \bar "|" \newMeasure
    bes'''^3 g''' dis''' b''^3 gis'' \clef alto e'' c'' a'^3 f' des' bes ges \bar "||" \newMeasure
    \break

    % Twelve-note arpeggio 27
    \clef alto \key c \major ees4^1 g b d' fis' bes'^3 des''^1\sa "D" \clef treble f'' a''^1 c''' e'''^1 gis'''^2 \bar "|" \newMeasure
    b'''^3 gis''' e''' c'''^3 a'' \clef alto f'' des'' bes'^3 fis'^1 d'^3 b g \bar "||" \newMeasure
  }
}
