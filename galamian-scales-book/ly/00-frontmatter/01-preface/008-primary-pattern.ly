\version "2.24.4"
\include "ly/shared/preface.ily"
\score {
  \new Staff \with {
    \override StaffSymbol.transparent = ##t
    \remove "Clef_engraver"
  } {
    \numericTimeSignature
    \time 4/4
    \stemUp
    \slurDown
    \tuplet 3/2 { e'8([ e' e'] }
    \tuplet 3/2 { e'8[ e' e'] }
    \tuplet 3/2 { e'8[ e' e'] }
    \tuplet 3/2 { e'8[ e' e']) }
    \bar "||"
  }
}
