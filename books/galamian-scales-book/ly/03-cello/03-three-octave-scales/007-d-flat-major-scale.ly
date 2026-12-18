\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative des, {
    \stemlessScales
    \clef bass
    \key des \major

    des4^1 f^4 ees^2 des ees f ges^1 aes bes c^1 des ees
    \bar "|"
    f^1 ges aes bes^1_\markup \fontsize #-3 \bold "I" c^3 \clef treble des^4 ees^1 f^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } ges^1 aes^2 bes^1 c
    \bar "|"
    \break
    des^3 c bes aes^2 ges f^\markup \fontsize #-3 \bold \center-column { "(2)" "3" } ees des^4 \clef bass c bes aes^4 ges
    \bar "|"
    f ees^4 des c bes^4 aes ges f^4 ees des f ees
    \bar "||"
  }
}
