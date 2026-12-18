\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight (source p12): quarters with bowings, eighths slurred in
% fours and in eights, sixteenths and thirty-seconds slurred over a bar,
% the groups of eight separated by dotted bar lines.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 4/4
    e4\downbow( e\upbow) e\downbow( e\upbow)
    \bar ":|." \noBreak
    e8([ e e e]) e([ e e e])
    \bar "|" \noBreak
    e8([ e e e] e[ e e e])
    \bar "||" \noBreak
    e16([ e e e] e[ e e e] \bar ";" \noBreak e[ e e e] e[ e e e])
    \bar "||" \noBreak
    \set subdivideBeams = ##t
    \set baseMoment = #(ly:make-moment 1/16)
    \set beatStructure = 2,2,2,2,2,2,2,2
    e32([ e e e e e e e] \bar ";" \noBreak
    e[ e e e e e e e] \bar ";" \noBreak
    e[ e e e e e e e] \bar ";" \noBreak
    e[ e e e e e e e])
    \bar "||"
  }
  \layout {
    \context {
      \Score
      \override SpacingSpanner.spacing-increment = #0.8
    }
  }
}
