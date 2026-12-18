\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch10-vn-va.ily"

% In one position: source/02-viola.pdf p70
\score {
  \new Staff \absolute {
    \stemlessScales
    \chTenSettings
    \clef alto \key c \major \positionMark "I"
    d4_1 f e g f a g b a c' b d' \bar "|" \newMeasure
    c' e' d' f' e' g' f' a' g' b' a' c'' \bar "|" \newMeasure
    d'' b' c'' a' b' g' a' f' g' e' f' d' \bar "|" \newMeasure
    e' c' d' b c' a b g a f g e \bar "||"
    \break

    \clef alto \key c \major \positionMark "II"
    f4^2\lowerLabel "1" "III" a g b a c' b d' c' e' d' f' \bar "|" \newMeasure
    e' g' f' a' g' b' a' c'' b' d'' c'' e'' \bar "|" \newMeasure
    f'' d'' e'' c'' d'' b' c'' a' b' g' a' f' \bar "|" \newMeasure
    g' e' f' d' e' c' d' b c' a b g \bar "||"
    \break

    \clef alto \key c \major \positionMark "IV"
    a4^2\lowerLabel "1" "V" c' b d' c' e' d' f' e' g' f' a' \bar "|" \newMeasure
    g' b' a' c'' b' d'' c'' e'' d'' f'' e'' g'' \bar "|" \newMeasure
    a'' f'' g'' e'' f'' d'' e'' c'' d'' b' c'' a' \bar "|" \newMeasure
    b' g' a' f' g' e' f' d' e' c' d' b \bar "||"
    \break

    \clef alto \key c \major \positionMark "VI"
    c'4^2\lowerLabel "1" "VII" e' d' f' e' g' f' a' g' b' a' c'' \bar "|" \newMeasure
    b' d'' c'' e'' d'' f'' e'' g'' f'' a'' g'' b'' \bar "|" \newMeasure
    c''' a'' b'' g'' a'' f'' g'' e'' f'' d'' e'' c'' \bar "|" \newMeasure
    d'' b' c'' a' b' g' a' f' g' e' f' d' \bar "||"
  }
}
