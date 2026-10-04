\version "2.24.4"
\include "ly/shared/violin-three-octave-scale-example.ily"

\score {
  \new Staff \relative c'' {
    \stemlessScales
    \clef treble
    \key e \minor

    e,4 g fis e fis g a b c dis e fis
    \bar "|"
    g a b c dis e fis g a b c dis
    \bar "|"
    \break
    e dis c b a g fis e dis c b a
    \bar "|"
    g fis e dis c b a g fis e g fis
    \bar "||"
  }
}
