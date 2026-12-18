\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative cis, {
    \stemlessScales
    \clef bass
    \key cis \minor

    cis4^1 e^4 dis^3 cis dis e fis^1 gis ais bis^1 cis dis
    \bar "|"
    e^1 fis gis ais^1_\markup \fontsize #-3 \bold "I" bis cis \clef treble dis^1 e^2 fis^1 gis^2 ais^1 bis
    \bar "|"
    \break
    cis^3 b a gis^2_4 fis e^2 dis^1_4 \clef bass cis^\markup \fontsize #-3 \bold \center-column { "(3)" "2" }_2 b a^0 gis^4 fis
    \bar "|"
    e dis^4 cis b a^4 gis fis e^4 dis cis e dis
    \bar "||"
  }
}
