\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees, {
    \stemlessScales
    \clef bass
    \key ees \major

    ees4^1 g^4 f^2 ees f g^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } aes^1 bes c d^0 ees^1 f
    \bar "|"
    g^1 aes bes c^1 \clef treble d ees^1 f^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } g^1 aes^2 bes^1 c d
    \bar "|"
    \break
    ees^3 d c bes^2 aes g^\markup \fontsize #-3 \bold \center-column { "(3)" "2" } f ees^4 d \clef bass c bes^4 aes
    \bar "|"
    g f^2 ees^1 d^0 c^4 bes aes g^\markup \fontsize #-3 \bold \center-column { "(0)" "4" } f^2 ees^1 g f
    \bar "||"
  }
}
