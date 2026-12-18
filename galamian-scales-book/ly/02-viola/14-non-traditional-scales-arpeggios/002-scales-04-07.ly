\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 4
    \clef alto \key c \major ees4^1 f g aes bes c' des' ees' f' \bar "|" \newMeasure
    ges' aes' bes' b'!^1\sa "A" cis'' dis'' e''^1 fis'' gis'' \bar "|" \newMeasure
    \clef treble a''^1 b'' cis''' d'''^1 e''' fis''' g'''^1 a''' b''' \bar "|" \newMeasure
    \break
    c''''^3 b'''^3 a''' g''' fis'''^3 e''' d''' cis'''^3 b'' \bar "|" \newMeasure
    a'' gis''^3 \clef alto fis'' e'' dis''^3 cis'' b' bes'^4 aes' \bar "|" \newMeasure
    ges' f' ees' des' c' bes aes g f \bar "||" \newMeasure
    \break

    % Scale 5
    \clef alto \key c \major c4\cellStart d ees f\cellEnd\gapStart g\gapEnd a bes c' d' \bar "|" \newMeasure
    e' f' g'^1 a' b' c'' d'' e'' fis'' \bar "|" \newMeasure
    \clef treble g''^1 a'' b''^1_1 cis''' d'''^1_3 e'''_1 fis'''^1 gis''' a'''_3 \bar "|" \newMeasure
    \break
    b''' a''' gis'''_3 fis''' e'''^2_1 d'''_3 cis'''^3 b'' a''_3 \bar "|" \newMeasure
    \clef alto g''^4 fis'' e''_4 d'' c''^2 b' a' g' f' \bar "|" \newMeasure
    e' d' c' bes a g f ees d \bar "||" \newMeasure
    \break

    % Scale 6
    \clef alto \key c \major c4\cellStart des ees^\markup \fontsize #-2 \musicglyph "accidentals.natural" f\cellEnd\gapStart g\gapEnd aes bes^\markup \fontsize #-2 \musicglyph "accidentals.natural" c' d' \bar "|" \newMeasure
    ees' f'^\markup \fontsize #-2 \musicglyph "accidentals.sharp" g'^1 a' bes' c''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" d'' e'' f'' \bar "|" \newMeasure
    \clef treble g''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" a'' b'' c'''^1 d'''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" e''' fis'''^1 g''' a'''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" \bar "|" \newMeasure
    \break
    b''' a'''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" g''' fis'''^3 e''' d'''^\markup \fontsize #-2 \musicglyph "accidentals.sharp" c'''^3 b'' a'' \bar "|" \newMeasure
    \clef alto g''^4^\markup \fontsize #-2 \musicglyph "accidentals.sharp" f'' e'' d'' c''^2^\markup \fontsize #-2 \musicglyph "accidentals.sharp" bes' a' g' f'^\markup \fontsize #-2 \musicglyph "accidentals.sharp" \bar "|" \newMeasure
    ees' d' c' bes^\markup \fontsize #-2 \musicglyph "accidentals.natural" aes g f ees^\markup \fontsize #-2 \musicglyph "accidentals.natural" des \bar "||" \newMeasure
    \break

    % Scale 7
    \clef alto \key c \major c4\cellStart d ees f ges aes\cellEnd\gapStart bes\gapEnd c' des' \bar "|" \newMeasure
    ees' e'!^1 fis' gis' ais' b' cis'' d''^1 e'' \bar "|" \newMeasure
    \clef treble fis''^1 gis'' a''^1 b'' c'''^1 d''' e'''^1 fis''' g''' \bar "|" \newMeasure
    \break
    a''' g''' fis''' e''' d'''^2 c''' b''^3 a'' gis'' \bar "|" \newMeasure
    \clef alto fis''^3 e'' d'' cis''^3\sa "A" b'^2 ais'^1 gis'^4 fis' e' \bar "|" \newMeasure
    ees' des' c' bes aes ges f ees d \bar "||" \newMeasure
  }
}
