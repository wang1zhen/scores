\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% C Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key c \major
    c4 e d f e g^4 f a \bar "|" \newMeasure
    g^0 b a c' b d'^4 c' e' \bar "|" \newMeasure
    d'^0 f' e' g' f' a'^4 g' b' \bar "|" \newMeasure
    \break

    \clef alto \key c \major
    a'^0 c'' b' d'' \clef treble c''\footStar\cutMark "Vi-" e''^2 d'' f'' \bar "|" \newMeasure
    e'' g''^2 f'' a'' g'' b''^2 a'' c''' \bar "|" \newMeasure
    c''' a'' b'' g''^2 a'' f'' g'' e''^2 \bar "|" \newMeasure
    \break

    \clef treble \key c \major
    f'' d'' e''\cutMark "-de" c''^2 \clef alto d'' b' c'' a'^0 \bar "|" \newMeasure
    b' g' a'^4 f' g' e' f' d'^0 \bar "|" \newMeasure
    e' c' d'^4 b c' a b g \bar "|" \newMeasure
    a f g^4 e f d e c \bar "||"
  }
}
