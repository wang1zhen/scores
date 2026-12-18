\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of five: 5/8 eighths and 5/4 sixteenth quintuplets.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 5/8
    e8[( e e e e)] \bar "||" \noBreak
    \time 5/4
    \tuplet 5/4 { e16[( e e e e] } \tuplet 5/4 { e[ e e e e] } \tuplet 5/4 { e[ e e e e] }
    \tuplet 5/4 { e[ e e e e] } \tuplet 5/4 { e[ e e e e)] } \bar "||"
  }
}
