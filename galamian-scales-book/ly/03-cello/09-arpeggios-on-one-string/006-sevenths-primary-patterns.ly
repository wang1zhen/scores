\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of eight (diminished and dominant sevenths), as printed on p102-103:
% eighths under one slur, then sixteen sixteenths under one slur.
\score {
  \new Staff \with {
    \override StaffSymbol.transparent = ##t
    \remove "Clef_engraver"
  } \relative e' {
    \numericTimeSignature
    \time 4/4
    e8( e e e e e e e) \bar "||" \noBreak
    e16( e e e e e e e \bar ";" \noBreak e e e e e e e e) \bar "||"
  }
}
