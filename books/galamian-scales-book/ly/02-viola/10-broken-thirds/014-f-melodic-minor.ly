\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% F Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key f \minor
    f4 aes g^0 bes aes c' bes d'^4 \bar "|" \newMeasure
    c' e' d'^0 f' e' g' f' aes' \bar "|" \newMeasure
    g' bes' aes' c'' bes' d'' c'' e''^2 \bar "|" \newMeasure
    \break

    \clef treble \key f \minor
    d'' f'' e''^2 g''^2 f''\cutMark "Vi-" aes'' g'' bes''^2 \bar "|" \newMeasure
    aes'' c''' bes'' d'''^2 c''' e''' d''' f'''^4 \bar "|" \newMeasure
    f''' des'''^2 ees''' c''' des''' bes''^2 c''' aes'' \bar "|" \newMeasure
    \break

    \clef treble \key f \minor
    bes'' g''^2 aes''\cutMark "-de" f'' g'' ees''^2 f'' des'' \bar "|" \newMeasure
    \clef alto ees'' c''^2 des'' bes' c'' aes' bes' g' \bar "|" \newMeasure
    aes' f' g' ees' f' des' ees' c' \bar "|" \newMeasure
    des' bes c' aes bes g aes f \bar "||"
  }
}
