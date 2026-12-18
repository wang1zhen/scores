\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass
    \key d \major \textMark \markup \fontsize #-1 "D Major" d,4^\thumbSign e, fis, g, a,^\thumbSign
    b, cis d \bar "|" e^\thumbSign fis g a b^\thumbSign cis' d' e' s4^\etcMark \bar "||"
    \key d \minor \textMark \markup \fontsize #-1 "D Melodic Minor" d,4^\thumbSign e, f, g,
    ais,^\thumbSign b, c d \bar "|" e^\thumbSign f g ais b^\thumbSign c' d' e' s4^\etcMark \bar "||"
  }
}
