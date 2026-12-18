\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% B-Flat Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key bes \major
    bes4 d'^4 c' ees' d'^0 f' ees' g' \bar "|" \newMeasure
    f' a'^4 g' bes' a'^0 c'' bes' d'' \bar "|" \newMeasure
    \clef treble c'' ees''^2 d'' f'' ees'' g''^2 f'' a'' \bar "|" \newMeasure
    g'' bes''^2 a'' c''' bes'' d''' d''' bes'' \bar "|" \newMeasure
    \break

    \clef treble \key bes \major
    c''' a'' bes'' g''^2 a'' f'' g'' ees''^2 \bar "|" \newMeasure
    f'' d'' ees'' c''^2 d'' bes' c'' a'^0 \bar "|" \newMeasure
    \clef alto bes' g' a'^4 f' g' ees' f' d'^0 \bar "|" \newMeasure
    ees' c' d'^4 bes c' a bes~ bes \bar "||"
  }
}
