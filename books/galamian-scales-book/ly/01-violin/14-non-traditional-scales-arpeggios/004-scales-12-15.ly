\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 12
    \clef treble \key c \major g4\cellStart a b c' d'\cellEnd\gapStart e'\gapEnd fis' gis' a' b' cis'' dis''^1 \bar "|" \newMeasure
    eis'' fis'' gis'' bes''^1 c''' d''' ees'''^1 f''' \ottava #1 g''' a'''^1 b''' c'''' \bar "|" \newMeasure
    \break
    d'''' c'''' b''' a''' g'''^3 f''' \ottava #0 ees''' d'''^3 c''' bes'' aes''^4\sa "A" ges'' \once \override NoteHead.font-size = #-3 \parenthesize fis'' \bar "|" \newMeasure
    eis''^2 dis'' cis'' b' a' gis' fis' e' d' c' b^2 a \bar "||" \newMeasure
    \break

    % Scale 13
    \clef treble \key c \major aes4 bes c' des' ees' f' g' a'^0 bes' c'' d'' e''^0 \bar "|" \newMeasure
    fis'' g'' a'' b''^1 cis''' dis''' e'''^1 fis''' \ottava #1 aes''' bes'''^1 c'''' des'''' \bar "|" \newMeasure
    \break
    ees'''' des'''' c'''' bes''' aes'''^3 fis'''^2 \ottava #0 e''' dis'''^3 cis''' b'' a''^4_3\sb "E" g'' \bar "|" \newMeasure
    fis'' e'' d'' c'' bes' a' g' f' ees' des' c'^2 bes \bar "||" \newMeasure
    \break

    % Scale 14
    \clef treble \key c \major a4 b cis' d' e' fis' gis' ais' b' cis'' ees''^3 f''!^4 \bar "|" \newMeasure
    g'' aes'' bes'' c'''^1 d''' e''' f'''^1 \ottava #1 g''' a'''! b'''!^1 cis'''' d'''' \bar "|" \newMeasure
    \break
    e'''' d'''' cis'''' b''' a'''^3 g''' f''' \ottava #0 e'''^3 d''' c''' bes''^3 aes'' \bar "|" \newMeasure
    g'' f''! ees'' cis''^2 b' ais' gis' fis' e' d' cis' b \bar "||" \newMeasure
    \break

    % Scale 15
    \clef treble \key c \major bes4 c' d' ees' f' g' a' b' c'' d''^1 e'' fis'' \bar "|" \newMeasure
    gis'' a'' b'' cis'''^1 dis''' eis''' fis'''^1 \ottava #1 gis''' ais''' bis'''^1 d'''' dis'''' \bar "|" \newMeasure
    \break
    eis'''' dis'''' d''''! bis''' ais'''^3 gis''' fis''' eis'''^3 \ottava #0 dis''' cis'''^1 b''^4\sa "E" a'' \bar "|" \newMeasure
    gis'' fis'' e'' d'' c'' b' a' g' f' ees' d' c' \bar "||" \newMeasure
  }
}
