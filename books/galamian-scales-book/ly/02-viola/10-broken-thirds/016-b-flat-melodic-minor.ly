\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% B-Flat Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key bes \minor
    bes4 des' c' ees' des' f' ees' g' \bar "|" \newMeasure
    f' a'^4 g' bes' a'^0 c'' bes' des'' \bar "|" \newMeasure
    \clef treble c'' ees''^2 des'' f'' ees'' g''^2 f'' a'' \bar "|" \newMeasure
    g'' bes''^2 a'' c''' bes'' des''' des''' bes'' \bar "|" \newMeasure
    \break

    \clef treble \key bes \minor
    c''' aes'' bes'' ges''^2 aes'' f'' ges'' ees''^2 \bar "|" \newMeasure
    f'' des'' ees'' c''^2 des'' bes' c'' aes' \bar "|" \newMeasure
    \clef alto bes' ges' aes' f' ges' ees' f' des' \bar "|" \newMeasure
    ees' c' des' bes c' a bes~ bes \bar "||"
  }
}
