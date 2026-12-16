\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key aes \major

    aes,4 c bes aes bes c des ees f g aes bes
    \bar "|"
    c des^\markup \fontsize #-3 \bold \center-column { "(3)" "1" }_1 ees f g aes^\markup \fontsize #-3 \bold "(1)" bes c_1 des^1 ees_1 f g
    \bar "|"
    \break
    aes^4 g^4 f ees des_4 c^3 bes aes g^2 f ees des
    \bar "|"
    c_2 bes aes g f ees des c bes aes c bes
    \bar "||"
  }
}
