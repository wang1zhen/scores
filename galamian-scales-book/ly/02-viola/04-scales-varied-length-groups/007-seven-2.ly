\version "2.24.4"
\include "ly/shared/exercise.ily"

% Groups of seven, exercise 2.
\score {
  \new Staff \absolute {
    \stemlessScales
    \clef alto \key c \major e4^1_1 f g a b c' d' \bar "|"
    e'_\markup \fontsize #-3 \bold \center-column { "1" "G" } f' g' a'^1 b' c'' d'' \bar "|"
    \clef treble e''_1 f'' g''^1 a'' b''^1 c''' d''' \bar "|"
    \break

    \clef treble \key c \major e'''^1_1 f''' g''' a''' g''' f''' e''' \bar "|" d'''^3_4 c'''
    b'' a''^4 g''_3 f'' e'' \bar "|" \clef alto d''^2 c'' b' a' g'_2 f' e' \bar "|" d' c' b a g
    f e \bar "||"
    \break
  }
}
