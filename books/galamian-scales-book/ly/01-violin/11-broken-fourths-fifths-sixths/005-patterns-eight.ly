\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight, as printed: eighths, then sixteenths (two groups), one
% slur over each measure.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    e8([ e e e] e[ e e e])
    \bar "||" \noBreak
    e16([ e e e] e[ e e e] e[ e e e] e[ e e e])
    \bar "||"
  }
}
