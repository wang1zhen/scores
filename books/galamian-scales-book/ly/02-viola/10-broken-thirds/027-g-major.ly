\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% G Major: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key g \major
    g4 b a c' b d'^4 c' e' \bar "|" \newMeasure
    d'^0 fis' e' g' fis' a'^4 g' b' \bar "|" \newMeasure
    a'^0 c'' b' d'' c'' e''^2 d'' fis'' \bar "|" \newMeasure
    \break

    \clef treble \key g \major
    e'' g''^2 fis'' a'' g''\cutMark "Vi-" b''^2 a'' c''' \bar "|" \newMeasure
    b'' d'''^2 c''' e''' d''' fis'''^2 e''' g''' \bar "|" \newMeasure
    g''' e''' fis''' d'''^2 e''' c''' d''' b''^2 \bar "|" \newMeasure
    \break

    \clef treble \key g \major
    c''' a'' b''\cutMark "-de" g''^2 a'' fis'' g'' e''^2 \bar "|" \newMeasure
    \clef alto fis'' d'' e'' c''^2 d'' b' c'' a'^0 \bar "|" \newMeasure
    b' g' a'^4 fis' g' e' fis' d'^0 \bar "|" \newMeasure
    e' c' d'^4 b c' a b g \bar "||"
  }
}
