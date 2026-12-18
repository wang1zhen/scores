\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% E-Flat Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key ees \major
    ees4 g^4 f aes g^0 bes aes c' \bar "|" \newMeasure
    bes d'^4 c' ees' d'^0 f' ees' g' \bar "|" \newMeasure
    f' aes' g' bes' aes' c'' bes' d'' \bar "|" \newMeasure
    \break

    \clef treble \key ees \major
    c'' ees''^2 d'' f'' ees''\cutMark "Vi-" g''^2 f'' aes'' \bar "|" \newMeasure
    g'' bes''^2 aes'' c''' bes'' d'''^2 c''' ees''' \bar "|" \newMeasure
    ees''' c''' d''' bes''^2 c''' aes'' bes'' g''^2 \bar "|" \newMeasure
    \break

    \clef treble \key ees \major
    aes'' f'' g''\cutMark "-de" ees''^2 f'' d'' ees'' c''^2 \bar "|" \newMeasure
    \clef alto d'' bes' c'' aes' bes' g' aes' f' \bar "|" \newMeasure
    g' ees' f' d'^0 ees' c' d'^4 bes \bar "|" \newMeasure
    c' aes bes g^0 aes f g^4 ees \bar "||"
  }
}
