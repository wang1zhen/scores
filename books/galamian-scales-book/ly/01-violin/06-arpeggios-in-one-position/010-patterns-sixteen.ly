\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of sixteen: sixteenths in 4/4 under one slur.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    e16([ e e e] e[ e e e] e[ e e e] e[ e e e])
    \bar "||"
  }
}
