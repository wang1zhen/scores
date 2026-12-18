\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c {
    \stemlessScales
    \clef alto
    \key c \minor

    c4 ees d c d ees f g a b c^1_\markup \fingerRows "3" "3" d
    \bar "|"
    ees f g_\markup \fingerRows "1" "1" a b c \clef treble d ees f_\markup \fingerRows "" "1" g^1_\markup \fingerRows "1" "1" a b
    \bar "|"
    \break
    c^4_\markup \fingerRows "" "4" bes^3_\markup \fingerRows "" "3" aes g^3_\markup \fingerRows "1" "3" f_3 ees d_\markup \fingerRows "" "3" \clef alto c bes aes g^3_3 f
    \bar "|"
    ees d c bes aes g f ees d c ees d
    \bar "||"
  }
}
