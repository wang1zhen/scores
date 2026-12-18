\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% G Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key g \minor
    g4^\markup \fontsize #-3 \bold \center-column { "(2)" "0" } bes a c' bes d'^4 c' e' \bar "|" \newMeasure
    d'^0 fis' e' g' fis' a'^2 g' bes' \bar "|" \newMeasure
    a'^2 c'' bes' d'' c'' e''^2 d'' fis'' \bar "|" \newMeasure
    \break

    \clef treble \key g \minor
    e'' g''^2 fis'' a'' g''\cutMark "Vi-" bes''^2 a'' c''' \bar "|" \newMeasure
    bes'' d'''^2 c''' e''' d''' fis'''^2 e''' g''' \bar "|" \newMeasure
    g''' ees''' f''' d'''^2 ees''' c''' d''' bes''^2 \bar "|" \newMeasure
    \break

    \clef treble \key g \minor
    c''' a'' bes''\cutMark "-de" g''^2 a'' f'' g'' ees''^2 \bar "|" \newMeasure
    \clef alto f'' d'' ees'' c''^2 d'' bes' c'' a'^0 \bar "|" \newMeasure
    bes' g' a'^4 f' g' ees' f' d'^0 \bar "|" \newMeasure
    ees' c' d'^4 bes c' a bes g \bar "||"
  }
}
