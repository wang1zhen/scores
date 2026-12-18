\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% G-Sharp Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key gis \minor
    gis4^1 b^3 ais^2 cis'^4 b^3 dis'^1 cis'^4 eis'^2 \bar "|" \newMeasure
    dis'^1 fisis'^3 eis'^2 gis'^4 fisis'^3 ais'^1 gis'^4 b'^2 \bar "|" \newMeasure
    ais' cis'' b' dis''^2 cis'' eis'' dis'' fisis''^2 \bar "|" \newMeasure
    \break

    \clef treble \key gis \minor
    eis'' gis'' fisis'' ais''^2 gis''\cutMark "Vi-" b'' ais'' cis'''^2 \bar "|" \newMeasure
    b'' dis''' cis''' eis'''^2 dis''' fisis''' eis''' gis'''^4 \bar "|" \newMeasure
    gis''' e'''^2 fis''' dis''' e''' cis'''^2 dis''' b''^1 \bar "|" \newMeasure
    \break

    \clef treble \key gis \minor
    cis''' ais''^2 b''\cutMark "-de" gis''^1 ais'' fis''^2 gis'' e''^1 \bar "|" \newMeasure
    \clef alto fis'' dis''^2 e'' cis''^1 dis''^2 b'^1 cis'' ais'^1 \bar "|" \newMeasure
    b'^1 gis' ais' fis' gis' e' fis' dis' \bar "|" \newMeasure
    e'^1 cis' dis' b cis' ais b gis^1 \bar "||"
  }
}
