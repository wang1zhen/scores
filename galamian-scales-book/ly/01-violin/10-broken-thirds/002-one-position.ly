\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% In one position: source/01-violin.pdf p59
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef treble \key c \major \positionMark "I"
    a4_1 c' b d' c' e' d' f' e' g' f' a' \bar "|" \newMeasure
    g' b' a' c'' b' d'' c'' e'' d'' f'' e'' g'' \bar "|" \newMeasure
    a'' f'' g'' e'' f'' d'' e'' c'' d'' b' c'' a' \bar "|" \newMeasure
    b' g' a' f' g' e' f' d' e' c' d' b \bar "||"
    \break

    \clef treble \key c \major \positionMark "II"
    c'4^2\lowerLabel "1" "III" e' d' f' e' g' f' a' g' b' a' c'' \bar "|" \newMeasure
    b' d'' c'' e'' d'' f'' e'' g'' f'' a'' g'' b'' \bar "|" \newMeasure
    c''' a'' b'' g'' a'' f'' g'' e'' f'' d'' e'' c'' \bar "|" \newMeasure
    d'' b' c'' a' b' g' a' f' g' e' f' d' \bar "||"
    \break

    \clef treble \key c \major \positionMark "IV"
    e'4^2\lowerLabel "1" "V" g' f' a' g' b' a' c'' b' d'' c'' e'' \bar "|" \newMeasure
    d'' f'' e'' g'' f'' a'' g'' b'' a'' c''' b'' d''' \bar "|" \newMeasure
    e''' c''' d''' b'' c''' a'' b'' g'' a'' f'' g'' e'' \bar "|" \newMeasure
    f'' d'' e'' c'' d'' b' c'' a' b' g' a' f' \bar "||"
    \break

    \clef treble \key c \major \positionMark "VI"
    g'4^2\lowerLabel "1" "VII" b' a' c'' b' d'' c'' e'' d'' f'' e'' g'' \bar "|" \newMeasure
    f'' a'' g'' b'' a'' c''' b'' d''' c''' e''' d''' f''' \bar "|" \newMeasure
    g''' e''' f''' d''' e''' c''' d''' b'' c''' a'' b'' g'' \bar "|" \newMeasure
    a'' f'' g'' e'' f'' d'' e'' c'' d'' b' c'' a' \bar "||"
  }
}
