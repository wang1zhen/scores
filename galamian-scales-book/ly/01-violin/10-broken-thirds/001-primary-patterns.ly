\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of twelve, as printed: sixteenths in 3/4, triplets in 4/4,
% sixteenths in 6/8 (beams subdivided by the eighth), one slur each.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 3/4
    e16([ e e e] e[ e e e] e[ e e e])
    \bar "||" \noBreak
    \time 4/4
    \tuplet 3/2 { e8([ e e] } \tuplet 3/2 { e8[ e e] }
    \tuplet 3/2 { e8[ e e] } \tuplet 3/2 { e8[ e e]) }
    \bar "||" \noBreak
    \time 6/8
    \set subdivideBeams = ##t
    \set baseMoment = #(ly:make-moment 1/8)
    e16([ e e e e e] e[ e e e e e])
    \bar "||"
  }
}
