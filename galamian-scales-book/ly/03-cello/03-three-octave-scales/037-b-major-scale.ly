\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative b, {
    \stemlessScales
    \clef bass
    \key b \major

    b4^1 dis^4 cis^2 b cis dis e^1 fis gis ais^1_\markup \fontsize #-3 \bold "I" b cis
    \bar "|"
    \clef treble dis^1 e fis gis^1 ais b cis^1 dis e^1 fis gis^1 ais
    \bar "|"
    \break
    b^3 ais gis fis^2 e dis^2 cis b^3 ais gis fis^4 e
    \bar "|"
    \clef bass dis cis^4_\markup \fontsize #-3 \bold "(I)" b ais gis^4 fis e dis^4 cis b dis cis
    \bar "||"
  }
}
