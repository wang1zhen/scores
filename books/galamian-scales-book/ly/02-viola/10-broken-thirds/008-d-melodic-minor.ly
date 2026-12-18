\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% D Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key d \minor
    d4 f e g^4 f a g^0 b \bar "|" \newMeasure
    a cis' b d'^4 cis' e' d'^0 f' \bar "|" \newMeasure
    e' g' f' a'^4 g' b' a'^0 cis'' \bar "|" \newMeasure
    \break

    \clef treble \key d \minor
    b' d'' cis'' e''^2 d''\cutMark "Vi-" f'' e'' g''^2 \bar "|" \newMeasure
    f'' a'' g'' b''^2 a'' cis''' b'' d'''^4 \bar "|" \newMeasure
    d''' bes''^2 c''' a'' bes'' g''^2 a'' f'' \bar "|" \newMeasure
    g'' e''^2 f''\cutMark "-de" d'' e'' c''^2 d'' bes' \bar "|" \newMeasure
    \break

    \clef alto \key d \minor
    c'' a'^0 bes' g' a'^4 f' g' e' \bar "|" \newMeasure
    f' d'^0 e' c' d'^4 bes c' a \bar "|" \newMeasure
    bes g^0 a f g^4 e f d \bar "||"
  }
}
