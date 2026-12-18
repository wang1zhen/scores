\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% A-Flat Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key aes \major
    aes4 c' bes des' c' ees' des' f' \bar "|" \newMeasure
    ees' g' f' aes' g' bes' aes' c'' \bar "|" \newMeasure
    \clef treble bes' des'' c'' ees''^2 des'' f'' ees'' g''^2 \bar "|" \newMeasure
    f'' aes'' g'' bes''^2 aes'' c''' c''' aes'' \bar "|" \newMeasure
    \break

    \clef treble \key aes \major
    bes'' g''^2 aes'' f'' g'' ees''^2 f'' des'' \bar "|" \newMeasure
    ees'' c''^2 des'' bes' c'' aes' bes' g' \bar "|" \newMeasure
    \clef alto aes' f' g' ees' f' des' ees' c' \bar "|" \newMeasure
    des' bes c' aes bes g aes~ aes \bar "||"
  }
}
