\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative c {
    \stemlessScales
    \clef alto
    \key c \minor

    c4 ees d c d ees f g aes b c d
    \bar "|"
    ees f g aes b c d ees \clef treble f g aes b
    \bar "|"
    \break
    c b aes g f \clef alto ees d c b aes g f
    \bar "|"
    ees d c b aes g f ees d c ees d
    \bar "||"
  }
}
