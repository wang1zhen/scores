\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

\score {
  \new Staff \with {
    \override StaffSymbol.transparent = ##t
    \remove "Clef_engraver"
  } \relative e' {
    \numericTimeSignature
    \time 9/8
    e8[( e e] e[ e e] e[ e e)] \bar "||"
  }
}
