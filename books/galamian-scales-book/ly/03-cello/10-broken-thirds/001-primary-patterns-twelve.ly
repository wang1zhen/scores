\version "2.24.4"
\include "ly/shared/patterns/patterns.ily"

% Groups of twelve: one slur over each group, in the order printed on p80 and p94.
\score {
  \new Staff \with {
    \override StaffSymbol.transparent = ##t
    \remove "Clef_engraver"
  } \relative e' {
    \numericTimeSignature
    \time 3/4
    e16( [ e e e ] e[ e e e ] e[ e e e ])
    \bar "||"

    \time 4/4
    \tuplet 3/2 { e8( e e } \tuplet 3/2 { e8 e e } \tuplet 3/2 { e8 e e } \tuplet 3/2 { e8 e e) }
    \bar "||"

    \time 6/8
    e16( [ e e e e e ] e[ e e e e e ])
    \bar "||"
  }
}
