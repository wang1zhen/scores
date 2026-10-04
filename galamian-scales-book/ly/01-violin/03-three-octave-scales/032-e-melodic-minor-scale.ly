\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key e \minor

    e,4 g fis e fis g a b cis dis e fis
    \bar "|"
    g a b cis dis e fis g a b cis dis
    \bar "|"
    \break
    e d c b a g fis e d c b a
    \bar "|"
    g fis e d c b a g fis e g fis
    \bar "||"
  }
}
