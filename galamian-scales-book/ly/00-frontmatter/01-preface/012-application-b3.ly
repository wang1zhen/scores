\version "2.24.4"
\include "ly/shared/preface.ily"
\score {
  \new Staff \relative c' {
    \clef treble
    \key g \major
    \numericTimeSignature
    \time 4/4
    \stemUp
    \slurDown
    \tuplet 3/2 { g8( b) a-- }
    \tuplet 3/2 { g8( a) b-- }
    \tuplet 3/2 { c8( d) e-- }
    \tuplet 3/2 { fis8( g) a-- }
    \bar "|"
  }
}
