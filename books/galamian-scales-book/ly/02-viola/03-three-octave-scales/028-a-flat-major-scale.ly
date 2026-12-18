\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative aes {
    \stemlessScales
    \clef alto
    \key aes \major

    aes4^\markup \fontsize #-3 \bold \center-column { "G" "1" }_\markup \fontsize #-3 \bold \center-column { "2" "C" } c bes aes bes c des ees f g aes^1 bes
    \bar "|"
    \clef treble c_\markup \fontsize #-3 \bold \center-column { "1" "D" } des ees f g aes^1 bes_1 c des^1_1 ees f g
    \bar "|"
    \break
    aes^4_4 g^4_4 f ees des c^3_3 bes aes g^3_3 f_\markup \fontsize #-3 \bold \circle "R" ees des
    \bar "|"
    \clef alto c bes aes g^3 f ees des c bes aes c bes
    \bar "||"
  }
}
