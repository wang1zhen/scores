\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% B Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key b \minor
    b4 d'^4 cis' e' d'^0 fis' e' gis' \bar "|" \newMeasure
    fis' ais'^4 gis' b' ais'^1 cis''^2 b' d'' \bar "|" \newMeasure
    \clef treble cis'' e''^2 d'' fis'' e'' gis''^2 fis'' ais'' \bar "|" \newMeasure
    gis'' b''^2 ais'' cis''' b'' d''' d''' b'' \bar "|" \newMeasure
    \break

    \clef treble \key b \minor
    cis''' a'' b'' g''^2 a'' fis'' g'' e''^2 \bar "|" \newMeasure
    fis'' d'' e'' cis''^2 d'' b' cis'' a' \bar "|" \newMeasure
    \clef alto b' g' a' fis' g' e' fis' d' \bar "|" \newMeasure
    e' cis' d' b cis' ais b~ b \bar "||"
  }
}
