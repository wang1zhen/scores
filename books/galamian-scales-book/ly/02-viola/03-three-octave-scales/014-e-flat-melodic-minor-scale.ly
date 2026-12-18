\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative ees {
    \stemlessScales
    \clef alto
    \key ees \minor

    ees4^1_\markup \fingerRows "2" "2" ges f ees f ges aes bes c d ees f
    \bar "|"
    ges_\markup \fingerRows "1" "1" aes bes^\markup \fontsize #-3 \bold \center-column { "(4)" "1" }_\markup \fingerRows "1" "3" c d \clef treble ees f^\markup \fontsize #-3 \bold "(1)"_\markup \fingerRows "" "1" ges aes^1_\markup \fingerRows "" "1" bes_1 c d
    \bar "|"
    \break
    ees des ces bes^3_\markup \fingerRows "1" "3" aes_4 ges f^\markup \fontsize #-3 \bold \center-column { "A" "4" }_\markup \fingerRows "" "3" ees \clef alto des ces bes aes
    \bar "|"
    ges_3 f_\markup \fingerRows "" "2" ees des ces bes aes ges f ees ges f
    \bar "||"
  }
}
