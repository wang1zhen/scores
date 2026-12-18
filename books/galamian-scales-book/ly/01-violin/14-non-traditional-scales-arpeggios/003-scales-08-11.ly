\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 8
    \clef treble \key c \major g4\cellStart aes bes c' d' ees'\cellEnd\gapStart f'\gapEnd ges' aes' \bar "|" \newMeasure
    bes' c'' des''^1 ees'' e''!^3 fis'' gis''^1\sa "E" ais'' b'' \bar "|" \newMeasure
    cis'''^1 d''' e'''^1 \ottava #1 fis''' gis''' a'''^1 b''' c''''^1 d'''' \bar "|" \newMeasure
    \break
    e'''' d'''' c'''' b'''^2 a''' gis'''^3 fis''' \ottava #0 e''' d'''^3 \bar "|" \newMeasure
    cis''' b'' ais''^3 gis'' fis'' e''^0 ees'' des'' c'' \bar "|" \newMeasure
    bes' aes' ges' f' ees' d' c' bes aes \bar "||" \newMeasure
    \break

    % Scale 9
    \clef treble \key c \major g4\cellStart a b c' d' ees' f'\cellEnd\gapStart fis'^3\gapEnd gis' \bar "|" \newMeasure
    ais' b'^1 cis'' d'' e'' f'' g'' a''^1_\markup \fontsize #-3 \bold \groupFinger "(3" bes''_1 \bar "|" \newMeasure
    c''' cis'''^1_\markup \fontsize #-3 \bold \groupFinger "1)" dis''' \ottava #1 e'''^1 fis''' gis''' a'''^1 b''' c'''' \bar "|" \newMeasure
    \break
    d'''' c'''' b''' a''' gis'''^3 fis''' \ottava #0 e''' dis'''^3 cis''' \bar "|" \newMeasure
    c'''! bes''^4 a'' g'' f'' e'' d'' cis'' b' \bar "|" \newMeasure
    ais'^1 gis'^4 fis' f'! ees' d' c' b a \bar "||" \newMeasure
    \break

    % Scale 10
    \clef treble \key c \major aes4\cellStart bes c' des' ees' e'!^1 fis'\cellEnd\gapStart g'\gapEnd a' \bar "|" \newMeasure
    b' c'' d''^1 ees'' f'' fis''^4 gis''^1\sa "E" ais'' b'' \bar "|" \newMeasure
    cis'''^1 d''' e''' \ottava #1 f'''^1 g''' a''' bes'''^1 c'''' des''''^\markup \fontsize #-3 \bold "(2)" \bar "|" \newMeasure
    \break
    ees'''' des'''' c''''^\markup \fontsize #-3 \bold "(2)" bes''' a'''^3 g''' f''' e'''^3 d''' \bar "|" \newMeasure
    \ottava #0 cis''' b''^2 ais'' gis''^4 fis'' f''!^2 ees'' d''^3 c'' \bar "|" \newMeasure
    b' a' g' fis'^3 e'^2 ees' des' c' bes \bar "||" \newMeasure
    \break

    % Scale 11
    \clef treble \key c \major a4\cellStart bes cis' d' ees' fis' g'\cellEnd\gapStart gis'\gapEnd a' \bar "|" \newMeasure
    bis' cis'' d''^1_3 eis''_1\sb "A" fis'' g''^4_3 aes''^1_4 b''_1\sb "E" c''' \bar "|" \newMeasure
    des'''^1_3 e'''_1 f''' \ottava #1 fis'''^1_3 g'''_1 ais''' b'''^1_1 c'''' dis'''' \bar "|" \newMeasure
    \break
    e''''^3 dis''''^3 c'''' b''' ais'''^3_2 g''' fis'''^1_3 f'''!^3_2 e'''_1 \bar "|" \newMeasure
    \ottava #0 des'''^1_3 c'''^3 b'' aes''^1_4\sb "A" g''^3\sa "E" fis'' eis'' d''^4_4\sb "D" cis'' \bar "|" \newMeasure
    bis' a'^0_1 gis'^4_3 g'!_2 fis'_1 ees'_4 d'^0 cis' bes \bar "||" \newMeasure
  }
}
