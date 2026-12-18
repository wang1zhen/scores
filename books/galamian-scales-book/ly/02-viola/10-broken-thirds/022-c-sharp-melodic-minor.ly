\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% C-Sharp Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key cis \minor
    cis4^1 e^2 dis^1 fis e gis fis ais \bar "|" \newMeasure
    gis^4 bis ais cis' bis dis' cis' e' \bar "|" \newMeasure
    dis'^4 fis' e' gis' fis' ais' gis' bis' \bar "|" \newMeasure
    \break

    \clef treble \key cis \minor
    ais'^4 cis'' bis' dis'' cis''\cutMark "Vi-" e''^2 dis'' fis'' \bar "|" \newMeasure
    e'' gis''^2 fis'' ais'' gis'' bis''^2 ais'' cis''' \bar "|" \newMeasure
    cis''' a'' b'' gis''^2 a'' fis'' gis'' e''^2 \bar "|" \newMeasure
    \break

    \clef treble \key cis \minor
    fis'' dis'' e''^\markup \fontsize #-3 \bold "(4)"\cutMark "-de" cis''^2 dis'' b' cis'' a'^0 \bar "|" \newMeasure
    \clef alto b' gis' a'^4 fis' gis' e' fis' dis'^1 \bar "|" \newMeasure
    e'^1 cis' dis' b cis' a b gis^1 \bar "|" \newMeasure
    a^1 fis gis^4 e fis dis e cis \bar "||"
  }
}
