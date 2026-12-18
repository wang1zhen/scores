\version "2.24.4"
\include "ly/shared/three-octave-scales.ily"

\score {
  \new RhythmicStaff \with {
    \override StaffSymbol.transparent = ##t
    \override TupletBracket.bracket-visibility = ##f
    \override TupletNumber.font-size = #-2
    \override Slur.height-limit = #2
  } {
    \numericTimeSignature
    \stemUp
    \slurDown
    \time 3/4
    c'16([ c'16 c'16 c'16]
    c'16[ c'16 c'16 c'16]
    c'16[ c'16 c'16 c'16])
    \bar "||"
    \time 4/4
    \tuplet 3/2 { c'8([ c'8 c'8] }
    \tuplet 3/2 { c'8[ c'8 c'8] }
    \tuplet 3/2 { c'8[ c'8 c'8] }
    \tuplet 3/2 { c'8[ c'8 c'8]) }
    \bar "||"
    \time 6/8
    c'16([ c'16 c'16 c'16 c'16 c'16]
    c'16[ c'16 c'16 c'16 c'16 c'16])
    \bar "||"
  }
}
