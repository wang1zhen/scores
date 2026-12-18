\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% D-Flat Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key des \major
    des4 f ees ges f aes ges bes \bar "|" \newMeasure
    aes c' bes des' c' ees' des' f' \bar "|" \newMeasure
    ees' ges' f' aes' ges' bes' aes' c'' \bar "|" \newMeasure
    \break

    \clef treble \key des \major
    bes' des'' c'' ees''^2 des''\cutMark "Vi-" f'' ees'' ges''^2 \bar "|" \newMeasure
    f'' aes'' ges'' bes''^2 aes'' c''' bes'' des'''^4 \bar "|" \newMeasure
    des''' bes''^2 c''' aes'' bes'' ges''^2 aes'' f'' \bar "|" \newMeasure
    \break

    \clef treble \key des \major
    ges'' ees''^2 f''\cutMark "-de" des'' ees'' c''^2 des'' bes' \bar "|" \newMeasure
    \clef alto c'' aes' bes' ges' aes' f' ges' ees' \bar "|" \newMeasure
    f' des' ees' c' des' bes c' aes \bar "|" \newMeasure
    bes ges aes f ges ees f des \bar "||"
  }
}
