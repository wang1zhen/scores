\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% B Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key b \major
    b4 dis'^4 cis' e' dis'^1 fis'^2 e' gis' \bar "|" \newMeasure
    fis' ais'^4 gis' b' ais'^1 cis''^2 b' dis'' \bar "|" \newMeasure
    \clef treble cis'' e''^2 dis'' fis'' e'' gis''^2 fis'' ais'' \bar "|" \newMeasure
    gis'' b''^2 ais'' cis''' b'' dis''' dis''' b'' \bar "|" \newMeasure
    \break

    \clef treble \key b \major
    cis''' ais'' b'' gis''^2 ais'' fis'' gis'' e''^2 \bar "|" \newMeasure
    fis'' dis'' e'' cis''^2 dis'' b' cis'' ais'^1 \bar "|" \newMeasure
    \clef alto b'^1 gis' ais'^4 fis' gis' e' fis' dis'^1 \bar "|" \newMeasure
    e'^1 cis' dis'^4 b cis' ais b~ b \bar "||"
  }
}
