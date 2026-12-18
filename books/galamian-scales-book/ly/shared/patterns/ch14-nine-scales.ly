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
    \set subdivideBeams = ##t
    \set baseMoment = #(ly:make-moment 1/8)
    \tuplet 3/2 { e16[( e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e] } \bar ";"
    \tuplet 3/2 { e16[ e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e] } \bar ";"
    \tuplet 3/2 { e16[ e e } \tuplet 3/2 { e e e } \tuplet 3/2 { e e e)] } \bar "||"
  }
}
