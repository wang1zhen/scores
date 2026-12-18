\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% F Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key f \major
    f4 a g^0 bes a c' bes d'^4 \bar "|" \newMeasure
    c' e' d'^0 f' e' g' f' a'^4 \bar "|" \newMeasure
    g' bes' a'^0 c'' bes' d'' c'' e''^2 \bar "|" \newMeasure
    \break

    \clef treble \key f \major
    d'' f'' e'' g''^2 f''\cutMark "Vi-" a'' g'' bes''^2 \bar "|" \newMeasure
    a'' c''' bes'' d'''^2 c''' e''' d''' f''' \bar "|" \newMeasure
    f''' d''' e''' c''' d''' bes''^2 c''' a'' \bar "|" \newMeasure
    bes'' g''^2 a''\cutMark "-de" f'' g'' e''^2 f'' d'' \bar "|" \newMeasure
    \break

    \clef alto \key f \major
    e'' c''^2 d'' bes' c'' a'^0 bes' g' \bar "|" \newMeasure
    a'^4 f' g' e' f' d'^0 e' c' \bar "|" \newMeasure
    d'^4 bes c' a bes g a f \bar "||"
  }
}
