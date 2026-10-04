\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e, {
    \stemlessScales
    \clef bass
    \key e \minor

    e4 g fis e fis g a b cis dis e fis
    \bar "|"
    \clef treble
    g a b cis dis e fis g a b cis dis
    \bar "|"
    \break
    e d c b a g fis e d c b a
    \bar "|"
    \clef bass
    g fis e d c b a g fis e g fis
    \bar "||"
  }
}
