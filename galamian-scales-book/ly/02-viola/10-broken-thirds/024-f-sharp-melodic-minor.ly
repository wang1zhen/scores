\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% F-Sharp Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key fis \minor
    fis4 a gis^1 b^2 a^1 cis' b dis'^4 \bar "|" \newMeasure
    cis' eis'^2 dis'^1 fis'^2 eis' gis' fis' a'^4 \bar "|" \newMeasure
    gis' b' a'^0 cis'' b' dis'' cis'' eis''^2 \bar "|" \newMeasure
    \break

    \clef treble \key fis \minor
    dis'' fis'' eis'' gis''^2 fis''\cutMark "Vi-" a'' gis'' b''^2 \bar "|" \newMeasure
    a'' cis''' b'' dis'''^2 cis''' eis''' dis''' fis'''^4 \bar "|" \newMeasure
    fis''' d'''^2 e''' cis''' d''' b''^2 cis''' a'' \bar "|" \newMeasure
    \break

    \clef treble \key fis \minor
    b'' gis''^2 a''\cutMark "-de" fis'' gis'' e''^2 fis'' d'' \bar "|" \newMeasure
    \clef alto e'' cis''^2 d'' b' cis'' a'^0 b' gis' \bar "|" \newMeasure
    a'^4 fis' gis' e' fis' d'^0 e' cis' \bar "|" \newMeasure
    d'^4 b cis' a b gis^1 a^1 fis \bar "||"
  }
}
