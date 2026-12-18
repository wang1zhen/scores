\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e, {
    \stemlessScales
    \clef bass
    \key e \major

    e4^1 gis^4 fis^2 e fis gis a^1 b cis dis^1 e fis
    \bar "|"
    gis^1 a b cis^1 \clef treble dis^3 e fis^1 gis^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } a^1 b^2 cis^1 dis
    \bar "|"
    \break
    e^3 dis cis b^2 a gis^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } fis e^4 dis \clef bass cis b^4 a
    \bar "|"
    gis fis^4 e dis cis^4 b a gis^4 fis e gis fis
    \bar "||"
  }
}
