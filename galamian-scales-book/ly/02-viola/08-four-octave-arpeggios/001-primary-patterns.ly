\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of twelve: four triplets in 4/4, three groups of four sixteenths
% in 3/4, two groups of six sixteenths in 6/8, each under one slur.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    \tuplet 3/2 { e8([ e e] } \tuplet 3/2 { e8[ e e] }
    \tuplet 3/2 { e8[ e e] } \tuplet 3/2 { e8[ e e]) }
    \bar "||" \noBreak
    \time 3/4
    e16([ e e e] e[ e e e] e[ e e e])
    \bar "||" \noBreak
    \time 6/8
    e16([ e e e e e] e[ e e e e e])
    \bar "||"
  }
}
