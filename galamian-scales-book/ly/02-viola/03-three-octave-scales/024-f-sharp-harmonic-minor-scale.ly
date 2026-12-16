\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis {
    \stemlessScales
    \clef alto
    \key fis \minor

    fis4^1_2 a gis fis gis a b cis d^1 eis fis gis
    \bar "|"
    a_1 b cis \clef treble d eis fis gis^1_1 a b^1_1 cis d eis
    \bar "|"
    \break
    fis^4_4 eis^4_4 d cis b a^4_4 gis fis eis d \clef alto cis b
    \bar "|"
    a gis_2 fis eis d cis^1 b a gis fis a gis
    \bar "||"
  }
}
