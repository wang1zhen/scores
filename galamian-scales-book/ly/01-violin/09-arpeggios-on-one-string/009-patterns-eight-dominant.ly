\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight: eighths in 4/4 under one slur, then sixteenths with a
% dotted bar line after each group of eight.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    e8([ e e e] e[ e e e])
    \bar "||" \noBreak
    e16([ e e e] e[ e e e] \bar ";" \noBreak e[ e e e] e[ e e e])
    \bar "||"
  }
}
