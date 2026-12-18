\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Viola p72 prints slurs in 4/4 and 3/4 only.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    \tuplet 3/2 { e8([ e e] }
    \tuplet 3/2 { e8[ e e] }
    \tuplet 3/2 { e8[ e e] }
    \tuplet 3/2 { e8[ e e]) }
    \bar "||"

    \time 3/4
    e16([ e e e] e[ e e e] e[ e e e])
    \bar "||"

    \time 6/8
    \set subdivideBeams = ##t
    \set baseMoment = #(ly:make-moment 1/8)
    \set beatStructure = 3,3
    e16[ e e e e e] e[ e e e e e]
    \bar "||"
  }
}
