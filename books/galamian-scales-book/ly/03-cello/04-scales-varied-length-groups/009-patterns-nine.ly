\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of nine: 9/8 eighths and sixteenth triplets in three dotted-bar groups.
\score {
  \new Staff \relative e' {
    \numericTimeSignature
    \time 9/8
    e8[( e e] e[ e e] e[ e e)] \bar "||" \noBreak
    \tuplet 3/2 { e16[( e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e] } \bar ";" \noBreak
    \tuplet 3/2 { e16[ e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e] } \bar ";" \noBreak
    \tuplet 3/2 { e16[ e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e)] } \bar "||"
  }
}
