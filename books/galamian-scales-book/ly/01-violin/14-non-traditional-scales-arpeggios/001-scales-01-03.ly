\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 1
    \clef treble \key c \major g4\cellStart a b\cellEnd\gapStart c'\gapEnd d' e' f' g' a' \bar "|" \newMeasure
    bes' c'' d'' ees''^1 f'' g'' aes'' bes'' c''' \bar "|" \newMeasure
    des'''^1 ees''' f''' \ottava #1 fis'''^1 gis''' ais''' b'''^1 cis'''' dis'''' \bar "|" \newMeasure
    \break
    e''''^3 dis''''^3 cis'''' b''' ais'''^3 gis''' fis''' f'''!^3 ees''' \bar "|" \newMeasure
    \ottava #0 des''' c'''^3 bes'' aes'' g''^2 f'' ees'' d'' c'' \bar "|" \newMeasure
    bes' a' g' f' e' d' c' b a \bar "||" \newMeasure
    \break

    % Scale 2
    \clef treble \key c \major aes4 bes c' des' ees' f' ges' aes' bes' \bar "|" \newMeasure
    b'!^1 cis'' dis'' e'' fis'' gis'' a''^1 b'' cis''' \bar "|" \newMeasure
    d'''^1 e''' fis''' \ottava #1 g'''^1 a''' b''' c''''^1 d'''' e'''' \bar "|" \newMeasure
    \break
    f''''^3 e''''^3 d'''' c'''' b'''^3 a''' g''' fis'''^3 e''' \bar "|" \newMeasure
    \ottava #0 d''' cis'''^3 b'' a'' gis''^2 fis'' e'' dis'' cis'' \bar "|" \newMeasure
    b' bes'^1 aes' ges' f' ees' des' c' bes \bar "||" \newMeasure
    \break

    % Scale 3
    \clef treble \key c \major a4 b cis' d' e' fis' g' a' b' \bar "|" \newMeasure
    c''^1 d'' e'' f'' g'' a'' bes''^1 c''' d''' \bar "|" \newMeasure
    \ottava #1 ees'''^1 f''' g''' aes'''^1 bes''' c'''' des''''^1 ees'''' f'''' \bar "|" \newMeasure
    \break
    ges''''^3 f''''^3 ees'''' des'''' c''''^3 bes''' aes''' g'''^3 f''' \bar "|" \newMeasure
    \ottava #0 ees''' d'''^3 c''' bes'' a''^3 g'' f'' e'' d'' \bar "|" \newMeasure
    c'' b' a' g' fis' e' d' cis' b \bar "||" \newMeasure
  }
}
