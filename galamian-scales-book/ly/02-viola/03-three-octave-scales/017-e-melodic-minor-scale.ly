\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e {
    \stemlessScales
    \clef alto
    \key e \minor

    e4 g fis e fis g a b cis dis e fis
    \bar "|"
    g a b cis dis e \clef treble fis g a b cis dis
    \bar "|"
    \break
    e d c b a g fis \clef alto e d c b a
    \bar "|"
    g fis e d c b a g fis e g fis
    \bar "||"
  }
}
