\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef bass
    \key b \major \textMark \markup \fontsize #-1 "B Major"
    dis,4^\thumbSign_\markup \fontsize #-3 "IV" e, fis, gis,
    ais,^\thumbSign_\markup \fontsize #-3 "III" b, cis dis \bar "|"
    e^\thumbSign_\markup \fontsize #-3 "II" fis gis ais b^\thumbSign_\markup \fontsize #-3 "I" cis'
    dis' e' s4^\etcMark \bar "||" \key c \minor \textMark \markup \fontsize #-1 "C Harmonic Minor"
    d,4^\thumbSign_\markup \fontsize #-3 "IV" ees, f, g, aes,^\thumbSign_\markup \fontsize #-3 "III"
    b, c d \bar "|" ees^\thumbSign_\markup \fontsize #-3 "II" f g aes
    b^\thumbSign_\markup \fontsize #-3 "I" c' d' ees' s4^\etcMark \bar "||"
  }
}
