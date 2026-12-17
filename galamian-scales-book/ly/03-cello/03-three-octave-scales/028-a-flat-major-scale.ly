\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative aes, {
    \stemlessScales
    \clef bass
    \key aes \major

    aes4^1 c^4 bes^2 aes bes c des^1 ees f g^1 aes bes
    \bar "|"
    \clef treble c^1 des ees f^1 g^\markup \fontsize #-3 \bold \center-column { \groupFinger "(2" "3" } aes^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" "4" } bes^1 c des^1 ees f^1 g
    \bar "|"
    \break
    aes^3 g f ees^2 des c^2 bes aes^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "4" } g^\markup \fontsize #-3 \bold \center-column { \groupFinger "2)" "3" } f ees^4 des
    \bar "|"
    \clef bass c bes^4 aes g f^4 ees des c^4 bes aes c bes
    \bar "||"
  }
}
