\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% E Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key e \major
    e4^2 gis fis a gis^1 b^2 a^1 cis' \bar "|" \newMeasure
    b dis'^4 cis' e' dis'^1 fis'^2 e'^1 gis' \bar "|" \newMeasure
    fis' a'^4 gis' b' a'^0 cis'' b' dis'' \bar "|" \newMeasure
    \break

    \clef treble \key e \major
    cis'' e''^2 dis'' fis'' e''\cutMark "Vi-" gis''^2 fis'' a'' \bar "|" \newMeasure
    gis'' b''^2 a'' cis''' b'' dis'''^2 cis''' e''' \bar "|" \newMeasure
    e''' cis''' dis''' b''^2 cis''' a'' b'' gis''^2 \bar "|" \newMeasure
    \break

    \clef treble \key e \major
    a'' fis'' gis''^\markup \fontsize #-3 \bold "(4)"\footStarLow\cutMark "-de" e''^2 fis'' dis'' e'' cis''^2 \bar "|" \newMeasure
    \clef alto dis'' b' cis'' a'^0 b' gis' a'^4 fis' \bar "|" \newMeasure
    gis' e' fis' dis'^1 e'^1 cis' dis'^4 b \bar "|" \newMeasure
    cis' a b gis^1 a^1 fis gis^4 e \bar "||"
  }
}
