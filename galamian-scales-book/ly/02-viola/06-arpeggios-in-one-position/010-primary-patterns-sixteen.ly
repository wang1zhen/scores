\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of sixteen: one slur over the bar.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    e16([ e e e] e[ e e e] e[ e e e] e[ e e e])
    \bar "||"
  }
}
