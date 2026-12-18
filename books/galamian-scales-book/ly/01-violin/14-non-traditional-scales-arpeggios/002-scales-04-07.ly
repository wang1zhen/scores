\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 4
    \clef treble \key c \major bes4^1 c' d' ees' f' g' aes' bes' c'' \bar "|" \newMeasure
    des'' ees'' f'' fis''^1\sa "E" gis'' ais'' b''^1 cis''' dis''' \bar "|" \newMeasure
    \ottava #1 e'''^1 fis''' gis''' a'''^1 b''' cis'''' d''''^1 e'''' fis'''' \bar "|" \newMeasure
    \break
    g''''^3 fis''''^3 e'''' d'''' cis''''^3 b''' a''' gis'''^3 fis''' \bar "|" \newMeasure
    \ottava #0 e''' dis'''^3 cis''' b'' ais''^3 gis'' fis'' f''!^4 ees'' \bar "|" \newMeasure
    des'' c'' bes' aes' g' f' ees' d' c' \bar "||" \newMeasure
    \break

    % Scale 5
    \clef treble \key c \major g4\cellStart a bes c'\cellEnd\gapStart d'\gapEnd e' f' g' a' \bar "|" \newMeasure
    b' c'' d''^1 e'' fis'' g'' a'' b'' cis''' \bar "|" \newMeasure
    d'''^1 e''' fis'''^1_1 \ottava #1 gis''' a'''^1_3 b'''_1 cis''''^1 dis'''' e''''_3 \bar "|" \newMeasure
    \break
    fis'''' e'''' dis''''_3 cis'''' b'''^2_1 a'''_3 gis'''^3 fis''' e'''_3 \bar "|" \newMeasure
    \ottava #0 d'''^4 cis''' b''_4 a'' g''^2 fis'' e'' d'' c'' \bar "|" \newMeasure
    b' a' g' f' e' d' c' bes a \bar "||" \newMeasure
    \break

    % Scale 6
    \clef treble \key c \major g4\cellStart aes bes^\markup \fontsize #-2 \musicglyph "accidentals.natural" c'\cellEnd\gapStart d'\gapEnd ees' f'^\markup \fontsize #-2 \musicglyph "accidentals.sharp" g' a' \bar "|" \newMeasure
    bes' c''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" d''^1 e'' f'' g''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" a'' b'' c''' \bar "|" \newMeasure
    d'''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" e''' fis''' \ottava #1 g'''^1 a'''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" b''' cis''''^1 d'''' e''''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" \bar "|" \newMeasure
    \break
    fis'''' e''''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" d'''' cis''''^3 b''' a'''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" g'''^3 fis''' e''' \bar "|" \newMeasure
    \ottava #0 d'''^4^\markup \fontsize #-2 \musicglyph "accidentals.sharp" c''' b'' a'' g''^2^\markup \fontsize #-2 \musicglyph "accidentals.sharp" f'' e'' d'' c''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" \bar "|" \newMeasure
    bes' a' g' f'^\markup \fontsize #-2 \musicglyph "accidentals.sharp" ees' d' c' bes^\markup \fontsize #-2 \musicglyph "accidentals.natural" aes \bar "||" \newMeasure
    \break

    % Scale 7
    \clef treble \key c \major g4\cellStart a bes c' des' ees'\cellEnd\gapStart f'\gapEnd g' aes' \bar "|" \newMeasure
    bes' b'!^1 cis'' dis'' eis'' fis'' gis'' a''^1 b'' \bar "|" \newMeasure
    cis'''^1 dis''' e'''^1 \ottava #1 fis''' g'''^1 a''' b'''^1 cis'''' d'''' \bar "|" \newMeasure
    \break
    e'''' d'''' cis'''' b''' a'''^2 g''' fis'''^3 e''' dis''' \bar "|" \newMeasure
    \ottava #0 cis'''^3 b'' a'' gis''^3\sa "E" fis''^2 eis''^1 dis''^4 cis'' b' \bar "|" \newMeasure
    bes' aes' g' f' ees' des' c' bes a \bar "||" \newMeasure
  }
}
