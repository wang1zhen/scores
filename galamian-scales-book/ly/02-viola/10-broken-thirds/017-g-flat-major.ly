\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% G-Flat Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key ges \major
    ges4 bes aes ces' bes des' ces' ees' \bar "|" \newMeasure
    des' f' ees' ges' f' aes' ges' bes' \bar "|" \newMeasure
    aes' ces'' bes' des'' ces'' ees''^2 des'' f'' \bar "|" \newMeasure
    \break

    \clef treble \key ges \major
    ees'' ges''^2 f'' aes'' ges''\cutMark "Vi-" bes''^2 aes'' ces''' \bar "|" \newMeasure
    bes'' des'''^2 ces''' ees''' des''' f'''^2 ees''' ges''' \bar "|" \newMeasure
    ges''' ees''' f''' des'''^2 ees''' ces''' des''' bes''^2 \bar "|" \newMeasure
    \break

    \clef treble \key ges \major
    ces''' aes'' bes''\cutMark "-de" ges''^2 aes'' f'' ges'' ees''^2 \bar "|" \newMeasure
    \clef alto f'' des'' ees'' ces''^2 des'' bes' ces'' aes' \bar "|" \newMeasure
    bes' ges' aes' f' ges' ees' f' des' \bar "|" \newMeasure
    ees' ces' des' bes ces' aes bes ges \bar "||"
  }
}
