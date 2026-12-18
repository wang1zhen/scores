\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of seven: 7/8 eighths grouped 4 + 3 and 3 + 4.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 7/8
    e8[( e e e] e[ e e)] \bar "||" \noBreak
    e8[( e e] e[ e e e)] \bar "||"
  }
}
