\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Chapter 13 primary patterns for groups of nine: 9/8 eighths, and in 6/8
% two beamed groups of nine sixteenth triplets divided by a dotted bar line.
% One slur over each pattern.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 9/8
    e8[( e e] e[ e e] e[ e e)] \bar "||"
    \time 6/8
    \set subdivideBeams = ##t
    \set baseMoment = #(ly:make-moment 1/8)
    \tuplet 3/2 { e16[( e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e] } \bar ";"
    \tuplet 3/2 { e16[ e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e)] } \bar "||"
  }
}
