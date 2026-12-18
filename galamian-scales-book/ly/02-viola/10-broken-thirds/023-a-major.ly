\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% A Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key a \major
    a4 cis' b d'^4 cis' e' d'^0 fis' \bar "|" \newMeasure
    e' gis' fis' a'^4 gis' b' a' cis'' \bar "|" \newMeasure
    \clef treble b' d'' cis'' e''^2 d'' fis'' e'' gis''^2 \bar "|" \newMeasure
    fis'' a'' gis'' b''^2 a'' cis''' cis''' a'' \bar "|" \newMeasure
    \break

    \clef treble \key a \major
    b''^2 gis''^2 a'' fis'' gis'' e''^2 fis'' d'' \bar "|" \newMeasure
    e'' cis''^2 d'' b' cis'' a'^0 b' gis' \bar "|" \newMeasure
    \clef alto a'^4 fis' gis' e' fis' d'^0 e' cis' \bar "|" \newMeasure
    d'^4 b cis' a b gis^1 a^1~ a \bar "||"
  }
}
