\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight as printed on p10 and p26: slurred pairs of quarters over two bars,
% eighths slurred by the bar, sixteenths under one slur.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    e4( e) e( e) \bar "|" \noBreak
    e4( e) e( e) \bar "||" \noBreak
    e8( e e e e e e e) \bar "|" \noBreak
    e8( e e e e e e e) \bar "||" \noBreak
    e16( e e e e e e e \bar ";" \noBreak e e e e e e e e) \bar "||"
  }
}
