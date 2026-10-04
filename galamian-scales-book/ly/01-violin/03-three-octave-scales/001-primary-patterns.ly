\version "2.24.4"
\include "ly/shared/violin-three-octave-scales.ily"

\layout {
  \context {
    \Staff
    \override Clef.full-size-change = ##t
    \remove "Clef_engraver"
    \override TimeSignature.font-size = #-0.4
    \override TupletNumber.font-size = #-2
    \override TupletBracket.bracket-visibility = ##f
    \override Slur.height-limit = #1.8
  }
}

\score {
  \new Staff \with {
    \override StaffSymbol.transparent = ##t
    \remove "Clef_engraver"
  } \relative e' {
    \numericTimeSignature
    \time 4/4
    \tuplet 3/2 { e8( e e) }
    \tuplet 3/2 { e8( e e) }
    \tuplet 3/2 { e8( e e) }
    \tuplet 3/2 { e8( e e) }
    \bar "||"

    \time 3/4
    e16( [ e e e ] e[ e e e ] e[ e e e ])
    \bar "||"

    \time 6/8
    e16( [ e e e e e ] e[ e e e e e ])
    \bar "||"
  }
}
