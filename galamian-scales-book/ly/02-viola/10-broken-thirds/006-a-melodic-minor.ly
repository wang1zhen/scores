\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% A Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key a \minor
    a4 c' b d'^4 c' e' d'^0 fis' \bar "|" \newMeasure
    e' gis' fis' a'^4 gis' b' a'^0 c'' \bar "|" \newMeasure
    b' d'' c'' e''^2 \clef treble d'' fis'' e'' gis''^2 \bar "|" \newMeasure
    fis'' a'' gis'' b'' a''^2 c''' c''' a'' \bar "|" \newMeasure
    \break

    \clef treble \key a \minor
    b'' g''^2 a'' f'' g'' e''^2 f'' d'' \bar "|" \newMeasure
    \clef alto e'' c''^2 d'' b' c'' a'^0 b' g' \bar "|" \newMeasure
    a'^4 f' g' e' f' d' e' c' \bar "|" \newMeasure
    d' b c' a b gis a~ a \bar "||"
  }
}
