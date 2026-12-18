\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% E Melodic Minor: source/02-viola.pdf
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key e \minor
    e4 g^4 fis a g^0 b a cis' \bar "|" \newMeasure
    b dis' cis' e' dis'^1 fis'^2 e' g' \bar "|" \newMeasure
    fis' a'^4 g' b' a'^0 cis'' b' dis'' \bar "|" \newMeasure
    \break

    \clef treble \key e \minor
    cis'' e''^2 dis'' fis'' e''\cutMark "Vi-" g''^2 fis'' a'' \bar "|" \newMeasure
    g'' b''^2 a'' cis''' b'' dis'''^2 cis''' e''' \bar "|" \newMeasure
    e''' c''' d''' b''^2 c''' a'' b'' g''^2 \bar "|" \newMeasure
    \break

    \clef treble \key e \minor
    a'' fis'' g''\cutMark "-de" e''^2 fis'' d'' e'' c''^2 \bar "|" \newMeasure
    \clef alto d'' b' c'' a'^0 b' g' a'^4 fis' \bar "|" \newMeasure
    g' e' fis' d'^0 e' c' d'^4 b \bar "|" \newMeasure
    c' a b g^0 a fis g^4 e \bar "||"
  }
}
