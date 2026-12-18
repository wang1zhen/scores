\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch14.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \autoLineBreaksOff
    \accidentalStyle forget
    % Scale 16
    \clef alto \key c \major c4\cellStart d ees f ges\cellEnd\gapStart a\gapEnd b c'^2 d' ees' fis'^1 gis' \bar "|" \newMeasure
    a'^1 \clef treble b' c'' ees'' f''^1 ges'' aes''^3 a''!^1 c''' d''' ees''' f''' \bar "|" \newMeasure
    \break
    ges'''^4 f'''^4 ees''' d''' c''' a''^3 aes'' ges'' f''^2 \clef alto ees'' c'' b' \bar "|" \newMeasure
    a' gis'^2 fis' ees'^4 d' c' b^2 a ges f ees d \bar "||" \newMeasure
    \break

    % Scale 17
    \clef alto \key c \major ees4^1 f ges aes a! c' d' ees' f' ges' a'^1 b' \bar "|" \newMeasure
    \clef treble c'' d'' ees''^1 fis'' gis'' a''^1 b'' c''' ees'''^1 f'''! ges''' aes''' \bar "|" \newMeasure
    \break
    beses'''^4 aes'''^4 ges''' f''' ees''' c'''^3 b''! a''! gis''^4 fis'' ees''^1 d''^3 \bar "|" \newMeasure
    \clef alto c'' b' a'^0 ges' f' ees' d' c' beses aes ges f \bar "||" \newMeasure
  }
}
