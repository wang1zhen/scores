\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 12
    \clef alto \key c \major c4\cellStart d e f g\cellEnd\gapStart a\gapEnd b cis' d' e' fis' gis'^1 \bar "|" \newMeasure
    ais' \clef treble b' cis'' ees''^1 f'' g'' aes''^1 bes'' c''' d'''^1 e''' f''' \bar "|" \newMeasure
    \break
    g''' f''' e''' d''' c'''^3 bes'' aes'' g''^3 f'' ees'' \clef alto des''^4\sa "D" ces'' \once \override NoteHead.font-size = #-3 \parenthesize b'! \bar "|" \newMeasure
    ais'^2 gis' fis' e' d' cis' b a g f e^2 d \bar "||" \newMeasure
    \break

    % Scale 13
    \clef alto \key c \major des4 ees f ges aes bes c' d'^0 ees' f' g' a'^0 \bar "|" \newMeasure
    b' \clef treble c'' d'' e''^1 fis'' gis'' a''^1 b'' des''' ees'''^1 f''' ges''' \bar "|" \newMeasure
    \break
    aes''' ges''' f''' ees''' des'''^3 b''^2 a'' gis''^3 fis'' e'' \clef alto d''^4_3\sb "A" c'' \bar "|" \newMeasure
    b' a' g' f' ees' d' c' bes aes ges f^3 ees \bar "||" \newMeasure
    \break

    % Scale 14
    \clef alto \key c \major d4 e fis g a b cis' dis' e' fis' aes'^3 bes'^4 \bar "|" \newMeasure
    \clef treble c'' des'' ees'' f''^1 g'' a'' bes''^1 c''' d''' e'''^1 fis''' g''' \bar "|" \newMeasure
    \break
    a''' g''' fis''' e''' d'''^3 c''' bes'' a''^3 g'' f'' ees''^3 des'' \bar "|" \newMeasure
    \clef alto c'' bes' aes' fis'^2 e' dis' cis' b a g fis e \bar "||" \newMeasure
    \break

    % Scale 15
    \clef alto \key c \major ees4 f g aes bes c' d' e' f' g'^1 a' b' \bar "|" \newMeasure
    \clef treble cis'' d'' e'' fis''^1 gis'' ais'' b''^1 cis''' dis''' eis'''^1 g''' gis''' \bar "|" \newMeasure
    \break
    ais''' gis''' g'''! eis''' dis'''^3 cis''' b'' ais''^3 gis'' fis''^1 e''^4\sa "A" d'' \bar "|" \newMeasure
    \clef alto cis'' b' a' g' f' e' d' c' bes aes g f \bar "||" \newMeasure
  }
}
