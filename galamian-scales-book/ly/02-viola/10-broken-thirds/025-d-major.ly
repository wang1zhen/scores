\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% D Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key d \major
    d4 fis e g^4 fis a g^0 b \bar "|" \newMeasure
    a cis' b d'^4 cis' e' d'^0 fis' \bar "|" \newMeasure
    e' g' fis' a'^4 g' b' a'^0 cis'' \bar "|" \newMeasure
    \break

    \clef treble \key d \major
    b' d'' cis'' e''^2 d''\cutMark "Vi-" fis'' e'' g''^2 \bar "|" \newMeasure
    fis'' a'' g'' b''^2 a'' cis''' b'' d'''^4 \bar "|" \newMeasure
    d''' b''^2 cis''' a'' b'' g''^2 a'' fis'' \bar "|" \newMeasure
    \break

    \clef treble \key d \major
    g'' e''^2 fis''\cutMark "-de" d'' e'' cis''^2 d'' b' \bar "|" \newMeasure
    \clef alto cis'' a'^0 b' g' a'^4 fis' g' e' \bar "|" \newMeasure
    fis' d'^0 e' cis' d'^4 b cis' a \bar "|" \newMeasure
    b g^0 a fis g^4 e fis d \bar "||"
  }
}
