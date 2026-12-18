\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 8
    \clef alto \key c \major c4\cellStart des ees f g aes\cellEnd\gapStart bes\gapEnd ces' des' \bar "|" \newMeasure
    ees' f' ges'^1 aes' a'!^3 b' cis''^1\sa "A" dis'' e'' \bar "|" \newMeasure
    \clef treble fis''^1 g'' a''^1 b'' cis''' d'''^1 e''' f'''^1 g''' \bar "|" \newMeasure
    \break
    a''' g''' f''' e'''^2 d''' cis'''^3 b'' a'' g''^3 \bar "|" \newMeasure
    \clef alto fis'' e'' dis''^3 cis'' b' a'^0 aes' ges' f' \bar "|" \newMeasure
    ees' des' ces' bes aes g f ees des \bar "||" \newMeasure
    \break

    % Scale 9
    \clef alto \key c \major c4\cellStart d e f g aes bes\cellEnd\gapStart b!^3\gapEnd cis' \bar "|" \newMeasure
    dis' e'^1 fis' g' a' bes' c'' d''^1_\markup \fontsize #-3 \bold \groupFinger "(3" ees''_1 \bar "|" \newMeasure
    \clef treble f'' fis''^1_\markup \fontsize #-3 \bold \groupFinger "1)" gis'' a''^1 b'' cis''' d'''^1 e''' f''' \bar "|" \newMeasure
    \break
    g''' f''' e''' d''' cis'''^3 b'' a'' gis''^3 fis'' \bar "|" \newMeasure
    \clef alto f''! ees''^4 d'' c'' bes' a' g' fis' e' \bar "|" \newMeasure
    dis'^1 cis'^4 b bes aes g f e d \bar "||" \newMeasure
    \break

    % Scale 10
    \clef alto \key c \major des4\cellStart ees f ges aes a!^1 b\cellEnd\gapStart c'\gapEnd d' \bar "|" \newMeasure
    e' f' g'^1 aes' bes' b'!^4 cis''^1\sa "A" dis'' e'' \bar "|" \newMeasure
    \clef treble fis''^1 g'' a'' bes''^1 c''' d''' ees'''^1 f''' ges'''^\markup \fontsize #-3 \bold "(2)" \bar "|" \newMeasure
    \break
    aes''' ges''' f'''^\markup \fontsize #-3 \bold "(2)" ees''' d'''^3 c''' bes'' a''^3 g'' \bar "|" \newMeasure
    \clef alto fis'' e''^2 dis'' cis''^4 b' bes'^2 aes' g'^3 f' \bar "|" \newMeasure
    e' d' c' b^3 a^2 aes ges f ees \bar "||" \newMeasure
    \break

    % Scale 11
    \clef alto \key c \major d4\cellStart ees fis g aes b c'\cellEnd\gapStart cis'\gapEnd d' \bar "|" \newMeasure
    eis' fis' g'^1_3 ais'_1\sb "D" b' c''^4_3 des''^1_4 e''_1\sb "A" f'' \bar "|" \newMeasure
    \clef treble ges''^1_3 a''_1 bes'' ces'''^1_3 c'''!_1 dis''' e'''^1_1 f''' gis''' \bar "|" \newMeasure
    \break
    a'''^3 gis'''^3 f''' e''' dis'''^3_2 c''' ces'''^1_3 bes''^3_2 a''_1 \bar "|" \newMeasure
    \clef alto ges''^1_3 f''^3 e'' des''^1_4\sb "D" c''^3\sa "A" b' ais' g'^4_4\sb "G" fis' \bar "|" \newMeasure
    eis' d'^0_1 cis'^4_3 c'!_2 b_1 aes_4 g^0 fis ees \bar "||" \newMeasure
  }
}
