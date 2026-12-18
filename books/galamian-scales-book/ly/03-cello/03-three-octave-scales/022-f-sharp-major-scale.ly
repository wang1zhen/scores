\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis, {
    \stemlessScales
    \clef bass
    \key fis \major

    fis4^1 ais^4 gis^2 fis gis ais b^1 cis dis eis^1 fis gis
    \bar "|"
    ais^1_\markup \fontsize #-3 \bold "I" b cis \clef treble dis^1 eis fis gis^1 ais b^1 cis dis^1 eis
    \bar "|"
    \break
    fis^3 eis dis cis^2 b ais^2 gis fis^4 eis dis \clef bass cis^4_\markup \fontsize #-3 \bold "(I)" b
    \bar "|"
    ais gis^4 fis eis dis^4 cis b ais^4 gis fis ais gis
    \bar "||"
  }
}
