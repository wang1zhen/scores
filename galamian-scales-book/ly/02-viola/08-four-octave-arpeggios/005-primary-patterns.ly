\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight: eight eighths, then sixteen sixteenths with a dotted
% bar line after the first eight, each under one slur.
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
