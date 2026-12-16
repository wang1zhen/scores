\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative a, {
    \stemlessScales
    \clef bass
    \key a \major

    a4^1 cis^4 b^2 a b cis d^0 e^1 fis gis a^0 b^1
    \bar "|"
    \clef treble cis^3 d^1_4 e_1 fis^1_3 gis_1 a b^1 cis d^1 e fis^1 gis
    \bar "|"
    \break
    a^3 gis fis e^2 d cis^2 b a^3_2 gis fis_3 e^3 d^1_4
    \bar "|"
    \clef bass cis^3_3 b a^0 gis^4 fis e d^0 cis^4 b a cis b
    \bar "||"
  }
}
