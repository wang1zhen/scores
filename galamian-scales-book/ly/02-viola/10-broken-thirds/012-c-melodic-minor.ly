\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% C Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key c \minor
    c4 ees d f ees g^4 f a \bar "|" \newMeasure
    g^0 b a c' b d'^4 c' ees' \bar "|" \newMeasure
    d'^0 f' ees' g' f' a'^4 g' b' \bar "|" \newMeasure
    \break

    \clef treble \key c \minor
    a' c'' b' d'' c''\cutMark "Vi-" ees''^2 d'' f'' \bar "|" \newMeasure
    ees'' g''^2 f'' a'' g'' b''^2 a'' c''' \bar "|" \newMeasure
    c''' aes'' bes'' g''^2 aes'' f'' g'' ees''^2 \bar "|" \newMeasure
    \break

    \clef treble \key c \minor
    f'' d'' ees''\cutMark "-de" c''^2 d'' bes' c'' aes' \bar "|" \newMeasure
    \clef alto bes' g' aes' f' g' ees' f' d'^0 \bar "|" \newMeasure
    ees' c' d'^4 bes c' aes bes g \bar "|" \newMeasure
    aes f g ees f d ees c \bar "||"
  }
}
