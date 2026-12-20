\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight: eighths over one bar, then the whole scale in
% thirty-seconds, one bow up and one bow down.
\score {
  \new Staff \relative e' {
    % Keep both complete bow strokes on one line at the book's pattern size.
    \override NoteHead.extra-spacing-width = #'(0.05 . -0.05)
    \numericTimeSignature
    \time 4/4
    e8([ e e e] e[ e e e]) \bar "||" \noBreak
    \time 7/4
    e32[( e e e] e[ e e e] \bar ";" \noBreak
    e[ e e e] e[ e e e] \bar ";" \noBreak
    e[ e e e] e[ e e e] \bar ";" \noBreak
    e[ e e e]) e[( e e e] \bar ";" \noBreak
    e[ e e e] e[ e e e] \bar ";" \noBreak
    e[ e e e] e[ e e e] \bar ";" \noBreak
    e[ e e e] e[ e e e])
    \bar "||"
  }
}
