\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight: eighths over two bars, sixteenths, thirty-seconds.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    e8( e e e e e e e) \bar "|" \noBreak
    e8( e e e e e e e) \bar "||" \noBreak
    e16( e e e e e e e \bar ";" \noBreak e e e e e e e e) \bar "||" \noBreak
    e32( e e e e e e e \bar ";" \noBreak e e e e e e e e \bar ";" \noBreak
    e e e e e e e e \bar ";" \noBreak e e e e e e e e) \bar "||"
  }
}
