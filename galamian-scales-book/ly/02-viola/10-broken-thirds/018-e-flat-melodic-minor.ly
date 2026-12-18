\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% E-Flat Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key ees \minor
    ees4 ges f aes ges bes aes c' \bar "|" \newMeasure
    bes d'^4 c' ees' d'^0 f' ees' ges' \bar "|" \newMeasure
    f' aes' ges' bes' aes' c'' bes' d'' \bar "|" \newMeasure
    \break

    \clef treble \key ees \minor
    c'' ees''^2 d'' f'' ees''\cutMark "Vi-" ges''^2 f'' aes'' \bar "|" \newMeasure
    ges'' bes''^2 aes'' c''' bes'' d'''^2 c''' ees''' \bar "|" \newMeasure
    ees''' ces''' des''' bes''^2 ces''' aes'' bes'' ges''^2 \bar "|" \newMeasure
    \break

    \clef treble \key ees \minor
    aes'' f'' ges''\cutMark "-de" ees''^2 f'' des'' ees'' ces''^2 \bar "|" \newMeasure
    \clef alto des'' bes' ces'' aes' bes' ges' aes' f' \bar "|" \newMeasure
    ges' ees' f' des' ees' ces' des' bes \bar "|" \newMeasure
    ces' aes bes ges aes f ges ees \bar "||"
  }
}
